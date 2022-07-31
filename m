From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The protonvpn-cli reconnect service fails on start
Date: Sun, 31 Jul 2022 20:52:06 +0000
Message-ID: <182071.c1200497911@nixpkgs.nixlore.dev>
In-Reply-To: <182071@nixpkgs.nixlore.dev>
References: <182071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182071#issuecomment-1200497911
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check it [here](https://nixpk.gs/pr-tracker.html?pr=176817).

Remember to remove the service on `~/.config/systemd/user/`. If you don't remove it, it will still use the old one.

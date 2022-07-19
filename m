From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The protonvpn-cli reconnect service fails on start
Date: Tue, 19 Jul 2022 13:08:13 +0000
Message-ID: <182071.c1189032192@nixpkgs.nixlore.dev>
In-Reply-To: <182071@nixpkgs.nixlore.dev>
References: <182071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182071#issuecomment-1189032192
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you picking this from the stable branch? This issue is related to protonvpn-nm-lib missing the dbus dependencies. A backport PR has been set [here](https://github.com/NixOS/nixpkgs/pull/176817), and the PR with the fix is located [here](https://github.com/NixOS/nixpkgs/pull/172939).

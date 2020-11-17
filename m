From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd unit doesn't report IP traffic
Date: Tue, 17 Nov 2020 17:44:44 +0000
Message-ID: <104070.c729091656@nixpkgs.nixlore.dev>
In-Reply-To: <104070@nixpkgs.nixlore.dev>
References: <104070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104070#issuecomment-729091656
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for completeness sake. I assume you did set `IPAccounting=yes` on the respective unit or set `DefaultIPAccounting=yes` in `systemd.conf`?

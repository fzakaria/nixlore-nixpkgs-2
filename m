From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwbuilder fails to start on sway/wayland
Date: Sat, 07 May 2022 04:01:48 +0000
Message-ID: <171845.c1120127859@nixpkgs.nixlore.dev>
In-Reply-To: <171845@nixpkgs.nixlore.dev>
References: <171845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171845#issuecomment-1120127859
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That did the trick! @elatov 

It was installed in my systemPackages which doesn't work but `nix-shell -I nixpkgs='https://github.com/NixOS/nixpkgs/archive/refs/heads/master.tar.gz' -p qt5.qtwayland fwbuilder` works. Are we able to make this pure enough where I don't need to be explicit?

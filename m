From: "fisx" <fisx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assertion (name' == name) failed at ... luksroot.nix:143:186
Date: Sat, 12 Feb 2022 19:11:34 +0000
Message-ID: <113337.c1037403218@nixpkgs.nixlore.dev>
In-Reply-To: <113337@nixpkgs.nixlore.dev>
References: <113337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113337#issuecomment-1037403218
X-GitHub-Login: fisx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if you try changing `name = "root";` to `name = "luksroot";`, or `devices.luksroot` to `devices.root`?

"luksroot" worked for me!

Given that I followed https://gist.github.com/martijnvermaat/76f2e24d0239470dd71050358b4d5134 to the letter and would have expected the name to be "root" (created with `lvcreate -l '100%FREE' -n root vg`), maybe the issue is still relevant?

Anyway, you helped @cole-h, thanks!

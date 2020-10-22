From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Thu, 22 Oct 2020 19:23:45 +0000
Message-ID: <101186.c714709799@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-714709799
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems some commit in [the new nixos-unstable](https://github.com/NixOS/nixpkgs/commit/007126eef72271480cb7670e19e501a1ad2c1ff2) fixed it for me.

Either that, or it was the ``/home/bart/.nix-profile/bin/qutebrowser``  I still had hanging around.... :sweat_smile: 

@IvarWithoutBones  @piotr-szegda Did you try to upgrade to the new nixos-unstable already?

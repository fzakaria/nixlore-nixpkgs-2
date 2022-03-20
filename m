From: "Freax13" <Freax13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gef: init at 2022.01
Date: Sun, 20 Mar 2022 17:57:03 +0000
Message-ID: <164985.rc830651858@nixpkgs.nixlore.dev>
In-Reply-To: <164985.rc830650864@nixpkgs.nixlore.dev>
References: <164985@nixpkgs.nixlore.dev> <164985.rc830650864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164985#discussion_r830651858
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gef/default.nix b/pkgs/development/tools/misc/gef/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    capstone
> +    ropper
> +  ];
> +
> +in stdenv.mkDerivation rec {
> +  pname = "gef";
> +  version = "2022.01";
> +  format = "other";

I suppose not.

I started this by copying the `pwndbg` package which also has this line:
https://github.com/NixOS/nixpkgs/blob/a6a8886d70a2b0ccd87e1623b6a4b96c9459a29a/pkgs/development/tools/misc/pwndbg/default.nix#L26

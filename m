From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.marshmallow: 3.13.0 -> 3.15.0
Date: Thu, 19 May 2022 06:11:13 +0000
Message-ID: <173429.rc876638490@nixpkgs.nixlore.dev>
In-Reply-To: <173429.patch.53466092bf22@nixpkgs.nixlore.dev>
References: <173429@nixpkgs.nixlore.dev> <173429.patch.53466092bf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173429#discussion_r876638490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -8,19 +8,20 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "seperman";
>      repo = "deepdiff";
> -    # 5.7.0 release not tagged https://github.com/seperman/deepdiff/issues/300
> -    rev = "f2ffdb83b2993f4f0bb7e854620f0acd0bf6339e";
> +    rev = "v${version}";
>      hash = "sha256-0UBx7sH2iMrLVl5FtHNTwoecLHi8GbInn75G3FSg4gk=";
>    };

No change in source hash!!  Noticed in https://github.com/NixOS/nixpkgs/pull/173364#issuecomment-1131254806

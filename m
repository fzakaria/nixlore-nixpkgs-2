From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix treeo, treex, elegy
Date: Tue, 29 Mar 2022 17:51:53 +0000
Message-ID: <166167.rc837750014@nixpkgs.nixlore.dev>
In-Reply-To: <166167.rc837746670@nixpkgs.nixlore.dev>
References: <166167@nixpkgs.nixlore.dev> <166167.rc837746670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166167#discussion_r837750014
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -8,21 +8,16 @@
>  
>  buildPythonPackage rec {
>    pname = "treeo";
> -  version = "0.4.0";
> +  version = "0.0.9";

Oh yeah, that's a good question. I'm basing this on https://github.com/NixOS/nixpkgs/pull/159933#discussion_r805494991 and https://github.com/NixOS/nixpkgs/pull/159933#issuecomment-1038732382. Maintainer @ndl concluded that 0.4.0 was an accidental release and that we should use 0.0.9 so I'm going based on that. Happy to adjust as others see fit though!

It appears that since https://github.com/NixOS/nixpkgs/pull/159933 there's now a version 0.0.11, so I'll update to that version now.

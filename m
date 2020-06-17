From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coq=5F8=5F12:_init_at_8.12+=CE=B21?=
Date: Wed, 17 Jun 2020 07:45:07 +0000
Message-ID: <90227.rc441347065@nixpkgs.nixlore.dev>
In-Reply-To: <90227.rc441110943@nixpkgs.nixlore.dev>
References: <90227@nixpkgs.nixlore.dev> <90227.rc441110943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90227#discussion_r441347065
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
> @@ -76,7 +76,7 @@ let
>      };
>      # versions of coq compatible with released mathcomp versions
>      coq-versions     = {
> -      "1.11.0"       = flip elem [ "8.7" "8.8" "8.9" "8.10" "8.11" ];
> +      "1.11.0"       = flip elem [ "8.7" "8.8" "8.9" "8.10" "8.11" "8.12" ];
>        "1.11+beta1"   = flip elem [ "8.7" "8.8" "8.9" "8.10" "8.11" ];

FWIW, I didn't check in Nix, but I did check in Coq's v8.12 CI before 1.11.0 was released.

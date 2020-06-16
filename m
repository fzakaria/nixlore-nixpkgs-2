From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coq=5F8=5F12:_init_at_8.12+=CE=B21?=
Date: Tue, 16 Jun 2020 20:06:29 +0000
Message-ID: <90227.rc441110943@nixpkgs.nixlore.dev>
In-Reply-To: <90227.patch.bbb225c4c82f@nixpkgs.nixlore.dev>
References: <90227@nixpkgs.nixlore.dev> <90227.patch.bbb225c4c82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90227#discussion_r441110943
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

I believe that 1.11+beta1 is compatible with Coq 8.12 as well. But do you really want to keep this beta version in the list of available versions? We usually remove the beta versions of Coq for instance...

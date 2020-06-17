From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coq=5F8=5F12:_init_at_8.12+=CE=B21?=
Date: Wed, 17 Jun 2020 08:26:30 +0000
Message-ID: <90227.rc441371729@nixpkgs.nixlore.dev>
In-Reply-To: <90227.rc441110943@nixpkgs.nixlore.dev>
References: <90227@nixpkgs.nixlore.dev> <90227.rc441110943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90227#discussion_r441371729
X-GitHub-Login: vbgl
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

I’ve just added “8.12” to the “1.11+beta1” list.

Whether said list should be kept or not is a different topic, slightly independent from this PR.

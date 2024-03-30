From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sat, 30 Mar 2024 12:35:14 +0000
Message-ID: <256946.rc1545333763@nixpkgs.nixlore.dev>
In-Reply-To: <256946.rc1545110345@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.rc1545110345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1545333763
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    repo = "actiona";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-4RKCNEniBBx0kDwdHVZOqXYeGCsH8g6SfVc8JdDV0hI=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches =
> +    lib.singleton ./fix-paths.patch

Well,  the the [Hammering Guides](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md) cited by @drupol pontificate the patches should be commented.

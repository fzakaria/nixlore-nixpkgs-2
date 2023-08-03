From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python310Packages.django: migrate to django_4
Date: Thu, 03 Aug 2023 19:02:41 +0000
Message-ID: <245436.rc1283605449@nixpkgs.nixlore.dev>
In-Reply-To: <245436.rc1283138059@nixpkgs.nixlore.dev>
References: <245436@nixpkgs.nixlore.dev> <245436.rc1283138059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245436#discussion_r1283605449
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -158,6 +158,16 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +  ```nix
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      django = super.django_3;
> +    };
> +  };
> +  ```
> +

thank you very much! :) that also adds directly the best practice to not get broken, so lgtm.

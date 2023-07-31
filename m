From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [wip] create maintainers/categories-set.nix
Date: Mon, 31 Jul 2023 04:41:52 +0000
Message-ID: <230439.rc1278787082@nixpkgs.nixlore.dev>
In-Reply-To: <230439.rc1278619246@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev> <230439.rc1278619246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439#discussion_r1278787082
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/categories-set.nix b/maintainers/categories-set.nix
> @@ -0,0 +1,766 @@
> [...]
> +
> +    where
> +
> +    - `handle` is the handle you are going to use in nixpkgs expressions;
> +       usually the same as the name but in camelCase
> +    - `name` is the category name
> +    - `description` is a description of the category
> +    - `relatedCategories` is a list of related categories

If there is no example for that, maybe mention this expectation.

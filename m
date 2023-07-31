From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [wip] create maintainers/categories-set.nix
Date: Mon, 31 Jul 2023 11:19:06 +0000
Message-ID: <230439.rc1279155193@nixpkgs.nixlore.dev>
In-Reply-To: <230439.rc1278619246@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev> <230439.rc1278619246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439#discussion_r1279155193
X-GitHub-Login: AndersonTorres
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

A practical example is not too hard. `audioVideo` is clearly related to `audio` and `video`.

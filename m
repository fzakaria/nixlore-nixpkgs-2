From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 19:42:20 +0000
Message-ID: <191532.rc973621231@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973611398@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973611398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973621231
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest
> +    responses
> +  ];
> +
> +  disabledTestPaths = [
> +    # Import errors in this file

Aaaah no, the `templates` folder is just some starter template for when they want to write a new scraper.

It's not intended to be working code.

Will update the comment.

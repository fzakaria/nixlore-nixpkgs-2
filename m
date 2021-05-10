From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Mon, 10 May 2021 23:36:47 +0000
Message-ID: <122442.rc629748889@nixpkgs.nixlore.dev>
In-Reply-To: <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev> <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#discussion_r629748889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -13,27 +13,25 @@
>  , wcmatch
>  , enrich
>  , python
> +, tenacity
> +, flaky
> +, yamllint

Bonus point: Appending to the bottom is fine, but sorting them, for example in the order they're used in and alphabetically, is helpful when browsing the list.

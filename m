From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add modRoot package option for building Go modules
Date: Wed, 31 Mar 2021 01:43:50 +0000
Message-ID: <117975.rc604537971@nixpkgs.nixlore.dev>
In-Reply-To: <117975.rc603862127@nixpkgs.nixlore.dev>
References: <117975@nixpkgs.nixlore.dev> <117975.rc603862127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117975#discussion_r604537971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -26,6 +27,7 @@ pet = buildGoModule rec {
>      sha256 = "0m2fzpqxk7hrbxsgqplkg7h2p7gv6s1miymv3gvw0cz039skag0s";
>    };
>  
> +  modRoot = ".";

> This specific doc example it is "." but it is common to need to override with Go modules so it should be in the documentation.

Maybe we find a better example where it isn't the default value?

> Maybe we add a special note so people don't have to go into the Nix lambda

What do you mean exactly?

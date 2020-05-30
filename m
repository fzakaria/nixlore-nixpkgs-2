From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Sat, 30 May 2020 19:10:37 +0000
Message-ID: <89209.rc432879601@nixpkgs.nixlore.dev>
In-Reply-To: <89209.patch.24a68bf1607d@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.patch.24a68bf1607d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r432879601
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/yggdrasil.nix b/nixos/tests/yggdrasil.nix
> @@ -69,6 +71,41 @@ in import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> +            routes = [{
> +              address = "200::";
> +              prefixLength = 7;
> +              via = bobPrefix + "::1";
> +            }];
> +          };
> +          services.httpd.enable = true;
> +          services.httpd.adminAddr = "foo@example.org";

Is this actually required?

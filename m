From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Tue, 09 Jun 2020 16:50:47 +0000
Message-ID: <89209.rc437576533@nixpkgs.nixlore.dev>
In-Reply-To: <89209.rc432879601@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.rc432879601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r437576533
X-GitHub-Login: ghost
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

Yes, there seems to be an assertion for this.

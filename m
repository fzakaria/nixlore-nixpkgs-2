From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Wed, 09 Feb 2022 21:48:14 +0000
Message-ID: <143134.rc803116166@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r803116166
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
> @@ -0,0 +1,58 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +  let
> +    certs = import ./common/acme/server/snakeoil-certs.nix;
> +    serverDomain = certs.domain;
> +    admin = {
> +      username = "admin";
> +      password = "snakeoilpass";
> +    };

This looks unused.

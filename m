From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Fri, 14 Jul 2023 22:21:29 +0000
Message-ID: <236407.rc1264214445@nixpkgs.nixlore.dev>
In-Reply-To: <236407.rc1262983542@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.rc1262983542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1264214445
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/withPackages.nix b/pkgs/development/interpreters/evcxr/withPackages.nix
> @@ -0,0 +1,109 @@
> [...]
> +          '${lib.generators.toJSON {} packageNames}' \
> +          "${cargoNix packageNames}/Cargo.lock" \
> +          "$out/init.evcxr"
> +      '';
> +
> +in
> +
> +rec {

Nope, removed

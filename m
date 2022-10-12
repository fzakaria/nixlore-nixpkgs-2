From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 12 Oct 2022 07:19:57 +0000
Message-ID: <195359.rc993082922@nixpkgs.nixlore.dev>
In-Reply-To: <195359.r1138554320@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.r1138554320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r993082922
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-activation-hooks/test/default.nix b/pkgs/build-support/setup-hooks/patch-activation-hooks/test/default.nix
> @@ -0,0 +1,307 @@
> [...]
> +          meta = {
> +            description = "Package test of patchActivatePosix";
> +            inherit (patchActivationPosix.meta) maintainers;
> +          };
> +        }
> +        ''
> +          set -eu -o pipefail
> +          # Check the setup hook script

Please add newlines between documented steps, this is really dense to read.

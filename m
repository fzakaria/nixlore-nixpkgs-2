From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 17:14:46 +0000
Message-ID: <254813.rc1337547906@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337547906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,220 @@
> [...]
> +            type = path;
> +            description = "Path to a file containing the public key of the local Rosenpass peer. Generate this by running {command}`rosenpass gen-keys`.";
> +          };
> +
> +          secret_key = mkOption {
> +            type = path;
> +            description = "Path to a file containing the secret key of the local Rosenpass peer. Generate this by running {command}`rosenpass gen-keys`.";
> +          };

here and in many other places lib.mdDoc are missing

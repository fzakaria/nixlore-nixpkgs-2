From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptos: init at unstable-2022-08-26
Date: Sun, 11 Sep 2022 16:07:06 +0000
Message-ID: <188850.rc967851937@nixpkgs.nixlore.dev>
In-Reply-To: <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
References: <188850@nixpkgs.nixlore.dev> <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188850#discussion_r967851937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/aptos/default.nix b/pkgs/applications/blockchains/aptos/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +let
> +  cargoHashes = {
> +    aptos = "sha256-y9wCwMCtvCu4MzW18MXZ2V+wwhuMkHF2hcevdvW17k4=";
> +    aptos-node = "sha256-gQabtMi7FpVCJJYeTLebL4d4fQMO6qf9Hhgj1vltR90=";
> +    aptos-tools = "sha256-FtSOkhHghhnIrrInpGi8n9rWjOB73fjHEBs3lpWbr20=";
> +  };
> +

Why are we not just inlining this?

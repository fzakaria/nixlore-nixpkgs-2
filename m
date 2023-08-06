From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonk: init at 0.3.2
Date: Sun, 06 Aug 2023 11:48:46 +0000
Message-ID: <194560.rc1285205758@nixpkgs.nixlore.dev>
In-Reply-To: <194560.patch.75c8b4cf2889@nixpkgs.nixlore.dev>
References: <194560@nixpkgs.nixlore.dev> <194560.patch.75c8b4cf2889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194560#discussion_r1285205758
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bonk/default.nix b/pkgs/tools/misc/bonk/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "bonk";
> +    rev = "v${version}";
> +    sha256 = "sha256-Y6Hia+B7kIvdvpuZwWGJBsn+pOBmMynXai4KWkNs4ck=";
> +  };
> +
> +  cargoHash = "sha256-XphSjB49zFB3zXYpdjjcVRdTAW2Bvg91aZkxDLvFy3M=";
> +
> +  meta = with lib; {

Could you please add `meta.mainProgram` in here ? With attributes sorted alphabetically and if you could remove the `with lib;` as well.

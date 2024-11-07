From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisparr: init at 2.0.0.548 + nixos/whisparr: initial commit
Date: Thu, 07 Nov 2024 16:38:17 +0000
Message-ID: <244172.rc1833003284@nixpkgs.nixlore.dev>
In-Reply-To: <244172.patch.db4f9004c8c4@nixpkgs.nixlore.dev>
References: <244172@nixpkgs.nixlore.dev> <244172.patch.db4f9004c8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244172#discussion_r1833003284
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr/package.nix b/pkgs/by-name/wh/whisparr/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  sqlite,
> +  zlib,
> +
> +  nixosTests,
> +}:
> +
> +let
> +  os = if stdenv.isDarwin then "osx" else "linux";

```suggestion
  os = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
```

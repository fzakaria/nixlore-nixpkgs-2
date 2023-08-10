From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] termusic: 0.7.10 -> 0.7.11
Date: Thu, 10 Aug 2023 09:17:37 +0000
Message-ID: <247425.rc1289821032@nixpkgs.nixlore.dev>
In-Reply-To: <247425.patch.847b914d2eb4@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev> <247425.patch.847b914d2eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425#discussion_r1289821032
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
> @@ -1,31 +1,38 @@
> [...]
> +    owner = "tramhao";
> +    repo = "termusic";
> +    rev = "v${version}";
> +    hash = "sha256-ykOBXM/WF+zasAt+6mgY2aSFCpGaYcqk+YI7YLM3MWs=";
>    };
>  
> -  cargoHash = "sha256-A83gLsaPm6t4nm7DJfcp9z1huDU/Sfy9gunP8pzBiCA=";
> +  cargoHash = "sha256-1Itrq4O/sCJNHNU1NrfKhCMb+JJYGfq/vsrMXvWDdJU=";

```suggestion
  cargoHash = "sha256-BrOpU0RFdlRXQIMjfHfs/XYIdBCYKFSA+5by/rGzC8Y=";
```

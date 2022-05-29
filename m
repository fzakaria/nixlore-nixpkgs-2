From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] er-patcher: init at 1.04-1
Date: Sun, 29 May 2022 01:05:54 +0000
Message-ID: <171172.rc884195461@nixpkgs.nixlore.dev>
In-Reply-To: <171172.patch.1893a3e11aeb@nixpkgs.nixlore.dev>
References: <171172@nixpkgs.nixlore.dev> <171172.patch.1893a3e11aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171172#discussion_r884195461
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/er-patcher/default.nix b/pkgs/tools/games/er-patcher/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "gurrgur";
> +    repo = "er-patcher";
> +    rev = "v${version}";
> +    sha256 = "sha256-SnqYGtdtl1KMwUAWvdPK0heHMBtwpH2Jk6lieng6ngw=";
> +  };
> +
> +  dontConfigure = true;
> +

Since `buildPhase` was removed, we need to include this :blush: 
```suggestion
  dontBuild = true;
```

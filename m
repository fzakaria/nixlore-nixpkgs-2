From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2mod_cli: init at 1.0.5
Date: Sun, 29 Nov 2020 23:40:19 +0000
Message-ID: <105391.rc532287209@nixpkgs.nixlore.dev>
In-Reply-To: <105391.patch.ba5e56f3e6bf@nixpkgs.nixlore.dev>
References: <105391@nixpkgs.nixlore.dev> <105391.patch.ba5e56f3e6bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105391#discussion_r532287209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2mod_cli/default.nix b/pkgs/games/r2mod_cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Foldex";
> +    repo = "r2mod_cli";
> +    rev = "v${version}";
> +    sha256 = "1g64f8ms7yz4rzm6xb93agc08kh9sbwkhvq35dpfhvi6v59j3n5m";
> +
> +  };

```suggestion
    sha256 = "1g64f8ms7yz4rzm6xb93agc08kh9sbwkhvq35dpfhvi6v59j3n5m";
  };
```

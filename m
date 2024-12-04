From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Wed, 04 Dec 2024 11:37:06 +0000
Message-ID: <244121.rc1869311775@nixpkgs.nixlore.dev>
In-Reply-To: <244121.patch.a60cefa0568f@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev> <244121.patch.a60cefa0568f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#discussion_r1869311775
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "DisnakeDev";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-J7nNVHhkQ9ekGjioObxaTL0OhjLjHHYlgbPdAG9Vz4o=";
> +  };
> +

```suggestion
  build-system = [ setuptools ];
```

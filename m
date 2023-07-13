From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 14:24:19 +0000
Message-ID: <243027.rc1262641254@nixpkgs.nixlore.dev>
In-Reply-To: <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev> <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#discussion_r1262641254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nodehun/default.nix b/pkgs/development/tools/nodehun/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "nodehun";
> +    rev = "03c9dcf1fcd965031a68553ccaf6487d1fe87f79";
> +    hash = "sha256-MoY95lSIQK1K4aIlMdPm93YxJuez9HYx2zlUhHvDao0=";
> +  };
> +
> +  npmDepsHash = "sha256-cr8zLJZ1470hzyqP1mOWvNBOf0HHoIsZgx8rCOhiFNw=";
> +
> +  nativeBuildInputs = [nodePackages.node-gyp python3];

```suggestion
  nativeBuildInputs = [ nodePackages.node-gyp python3 ];
```

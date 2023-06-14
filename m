From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettierd: init at 0.23.3
Date: Wed, 14 Jun 2023 21:26:41 +0000
Message-ID: <231712.rc1230187517@nixpkgs.nixlore.dev>
In-Reply-To: <231712.patch.bff93b355595@nixpkgs.nixlore.dev>
References: <231712@nixpkgs.nixlore.dev> <231712.patch.bff93b355595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231712#discussion_r1230187517
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "fsouza";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-M9VA67Ix2aKS5V0cA0cFPXkASoAyFxW6rEopSYXtyiA=";
> +  };
> +
> +  packageJSON = "${src}/package.json";
> +  yarnLock = "${src}/yarn.lock";

```suggestion
  yarnLock = ./yarn.lock;
```

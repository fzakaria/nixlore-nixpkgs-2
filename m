From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] re-flex: init at 3.3.1
Date: Tue, 07 Mar 2023 13:14:01 +0000
Message-ID: <219895.rc1127836049@nixpkgs.nixlore.dev>
In-Reply-To: <219895.patch.bfe60278b96c@nixpkgs.nixlore.dev>
References: <219895@nixpkgs.nixlore.dev> <219895.patch.bfe60278b96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219895#discussion_r1127836049
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/re-flex/default.nix b/pkgs/development/tools/parsing/re-flex/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "L7p2u0tRfC80FDkf+5aNxcMVWlHgJoTirGMsSeGqv9A=";
> +  };
> +
> +  nativeBuildInputs = [ boost autoconf automake ];
> +
> +  doCheck = true;
> +  doInstallCheck = true;

```suggestion
```
These aren't needed, they're enabled by default.

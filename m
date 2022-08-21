From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-redis: init at 2.17.0
Date: Sun, 21 Aug 2022 02:22:50 +0000
Message-ID: <187414.rc950775452@nixpkgs.nixlore.dev>
In-Reply-To: <187414.patch.7912cc116f74@nixpkgs.nixlore.dev>
References: <187414@nixpkgs.nixlore.dev> <187414.patch.7912cc116f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187414#discussion_r950775452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/riot-redis/default.nix b/pkgs/development/tools/riot-redis/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildInputs = [ jre_headless ];
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin

```suggestion
```

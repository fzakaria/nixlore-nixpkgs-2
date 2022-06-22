From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Wed, 22 Jun 2022 12:48:56 +0000
Message-ID: <178441.rc903700542@nixpkgs.nixlore.dev>
In-Reply-To: <178441.rc903683057@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev> <178441.rc903683057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#discussion_r903700542
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
> @@ -0,0 +1,45 @@
> [...]
> +    yarnLock = "${src}/web/yarn.lock";
> +    sha256 = yarnSha256;
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    yarn build

Doesn't build.

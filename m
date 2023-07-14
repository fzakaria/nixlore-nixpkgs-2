From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 08:06:14 +0000
Message-ID: <242681.rc1263434051@nixpkgs.nixlore.dev>
In-Reply-To: <242681.r1529830196@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.r1529830196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263434051
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/gi-crystal/default.nix b/pkgs/applications/misc/collision/gi-crystal/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    chmod +w shard.lock
> +    shards build --error-trace
> +    shards install
> +
> +    ./bin/gi-crystal -o src/auto
> +  '';
> +
> +  installPhase = ''

Missing phase hooks

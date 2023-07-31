From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: use buildNpmPackage, 0.114 -> 0.115
Date: Mon, 31 Jul 2023 15:07:46 +0000
Message-ID: <245953.rc1279449099@nixpkgs.nixlore.dev>
In-Reply-To: <245953.rc1279015475@nixpkgs.nixlore.dev>
References: <245953@nixpkgs.nixlore.dev> <245953.rc1279015475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245953#discussion_r1279449099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
> @@ -1,37 +1,36 @@
> [...]
> +
> +  npmRoot = "ui";
>  
>    nativeBuildInputs = [
> -    nodejs_18
> +    nodejs
> +    npmHooks.npmConfigHook
>    ];

Oh that makes sense.

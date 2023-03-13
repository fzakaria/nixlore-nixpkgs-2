From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 0.8.0 -> 0.8.1
Date: Mon, 13 Mar 2023 12:55:52 +0000
Message-ID: <218843.rc1133897367@nixpkgs.nixlore.dev>
In-Reply-To: <218843.rc1133854408@nixpkgs.nixlore.dev>
References: <218843@nixpkgs.nixlore.dev> <218843.rc1133854408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218843#discussion_r1133897367
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -36,24 +40,26 @@ let
> [...]
>        "sled"
> -      "metrics"
> -      "telemetry-otlp"
>        "lmdb"
>        "sqlite"
>      ]);
>  
> +    # Workaround until upstream fixes integration test race condition

Done

From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dart: 2.18.4 -> 2.19.3, refactor, and add tests
Date: Tue, 07 Mar 2023 06:07:11 +0000
Message-ID: <219875.rc1127379117@nixpkgs.nixlore.dev>
In-Reply-To: <219875.rc1127269650@nixpkgs.nixlore.dev>
References: <219875@nixpkgs.nixlore.dev> <219875.rc1127269650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219875#discussion_r1127379117
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
> @@ -2,15 +2,16 @@
> [...]
>      base = "https://storage.googleapis.com/dart-archive/channels";
>      x86_64 = "x64";
>      i686 = "ia32";
>      aarch64 = "arm64";
>      # Make sure that if the user overrides version parameter they're
>      # also need to override sources, to avoid mistakes
> -    version = "2.18.0";
> +    version = "2.19.3";

It wasn't me who added that.

Do I remove it?

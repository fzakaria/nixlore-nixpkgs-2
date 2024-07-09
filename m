From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Reference packages directly in `allowUnfreePredicate`
Date: Tue, 09 Jul 2024 08:54:59 +0000
Message-ID: <232324.rc1670054989@nixpkgs.nixlore.dev>
In-Reply-To: <232324.rc1669916441@nixpkgs.nixlore.dev>
References: <232324@nixpkgs.nixlore.dev> <232324.rc1669916441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232324#discussion_r1670054989
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -100,14 +100,14 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> -      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
> -        "roon-server"
> -        "vscode"
> -      ];
> +      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) (map lib.getName [
> +        roon-server
> +        vscode-fhs
> +      ]);

What does "created a Nixpkgs instance" mean?

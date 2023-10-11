From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: init at 0.1
Date: Wed, 11 Oct 2023 08:22:23 +0000
Message-ID: <260344.rc1354383782@nixpkgs.nixlore.dev>
In-Reply-To: <260344.patch.a8b796bdf53b@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev> <260344.patch.a8b796bdf53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344#discussion_r1354383782
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  cowsql,
> +  raft-canonical,
> +  sqlite,
> +  udev,
> +  installShellFiles,
> +  nixosTests,
> +  gitUpdater,
> +  callPackage,

These seem unnescesarry
```suggestion
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsverity-utils: init at 1.5
Date: Tue, 24 May 2022 17:43:25 +0000
Message-ID: <154572.rc880790442@nixpkgs.nixlore.dev>
In-Reply-To: <154572.patch.1a170493e56b@nixpkgs.nixlore.dev>
References: <154572@nixpkgs.nixlore.dev> <154572.patch.1a170493e56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154572#discussion_r880790442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fsverity-utils/default.nix b/pkgs/os-specific/linux/fsverity-utils/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv
> +, lib
> +, fetchgit
> +, openssl
> +, enableShared ? !stdenv.hostPlatform.isStatic
> +, enableManpages ? false

```suggestion
```
Why do we have that option at all? If they are in a different output you can disable installing man pages altogether if you don't want them.

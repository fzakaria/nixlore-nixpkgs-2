From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: init at 1.4.0
Date: Thu, 03 Aug 2023 15:50:48 +0000
Message-ID: <246975.rc1283400427@nixpkgs.nixlore.dev>
In-Reply-To: <246975@nixpkgs.nixlore.dev>
References: <246975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246975#discussion_r1283400427
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, guile_3_0
> +, guile-gnutls
> +, guile-git
> +, git
> +, libgcrypt
> +, sqlite
> +, bzip2
> +, pkgconfig

```suggestion
, pkg-config
```

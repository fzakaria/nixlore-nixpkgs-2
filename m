From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Sun, 31 Oct 2021 22:43:23 +0000
Message-ID: <144010.rc739886785@nixpkgs.nixlore.dev>
In-Reply-To: <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev> <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#discussion_r739886785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, pkg-config
> +, openssl
> +, doxygen
> +, wafHook
> +, systemd
> +, python3
> +, python3Packages
> +, withSystemd ? true

```suggestion
, withSystemd ? stdenv.isLinux
```

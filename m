From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Wed, 07 Sep 2022 08:51:44 +0000
Message-ID: <188272.rc964568604@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r964568604
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
> @@ -0,0 +1,435 @@
> [...]
> +    in
> +    {
> +
> +      # Create a symlink tree of vendored sources
> +      symlink = mkInternalPkg "symlink" ./symlink/symlink.go;
> +
> +      # Install development dependencies from tools.go
> +      install = mkInternalPkg "symlink" ./install/install.go;

```suggestion
      install = mkInternalPkg "install" ./install/install.go;
```

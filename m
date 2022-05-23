From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Mon, 23 May 2022 23:44:01 +0000
Message-ID: <173782.rc879942758@nixpkgs.nixlore.dev>
In-Reply-To: <173782.patch.7d4af5de4090@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.patch.7d4af5de4090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r879942758
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, stdenv
> +, fetchgit
> +, gobject-introspection
> +, lib
> +}:
> +python3Packages.buildPythonApplication {
> +  pname = "blueprint-compiler";
> +  version = "0.1.0";

```suggestion
  version = "0.pre+date=2022-05-17";
```

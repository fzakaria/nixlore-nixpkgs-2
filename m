From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taplo: init
Date: Thu, 29 Jul 2021 09:41:24 +0000
Message-ID: <131909.rc678994663@nixpkgs.nixlore.dev>
In-Reply-To: <131909.patch.4fcccf07623d@nixpkgs.nixlore.dev>
References: <131909@nixpkgs.nixlore.dev> <131909.patch.4fcccf07623d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131909#discussion_r678994663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14396,6 +14396,10 @@ in
>      stdenv = gccStdenv;
>    };
>  
> +  taplo-cli = callPackage ../development/tools/taplo/cli.nix { };
> +
> +  taplo-lsp = callPackage ../development/tools/taplo/lsp.nix { };

```suggestion
  taplo-cli = callPackage ../development/tools/taplo-cli { };

  taplo-lsp = callPackage ../development/tools/taplo-lsp { };
```

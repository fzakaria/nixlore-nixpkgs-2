From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: init at 0.5.2
Date: Sun, 07 Feb 2021 23:56:11 +0000
Message-ID: <112346.rc571721702@nixpkgs.nixlore.dev>
In-Reply-To: <112346.patch.c2206a145f08@nixpkgs.nixlore.dev>
References: <112346@nixpkgs.nixlore.dev> <112346.patch.c2206a145f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112346#discussion_r571721702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/upterm/default.nix b/pkgs/tools/misc/upterm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  vendorSha256 = null;
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    $out/bin/gendoc
> +    rm $out/bin/gendoc
> +    installManPage etc/man/man1/*

```suggestion
    installManPage etc/man/man*/*
```

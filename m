From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: add man pages and shell completions
Date: Sat, 27 Mar 2021 22:15:05 +0000
Message-ID: <117778.rc602798644@nixpkgs.nixlore.dev>
In-Reply-To: <117778.patch.414d17a17baf@nixpkgs.nixlore.dev>
References: <117778@nixpkgs.nixlore.dev> <117778.patch.414d17a17baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117778#discussion_r602798644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -21,6 +21,18 @@ buildGoModule rec {
>  
>    subPackages = [ "." ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    $out/bin/hugo gen man
> +    gzip man/*

```suggestion
```
this is done automatically.

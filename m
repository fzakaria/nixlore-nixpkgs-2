From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: 1.2.0 -> 1.4.4
Date: Thu, 15 Jun 2023 20:23:32 +0000
Message-ID: <236780.rc1231500425@nixpkgs.nixlore.dev>
In-Reply-To: <236780.patch.94a367224c1e@nixpkgs.nixlore.dev>
References: <236780@nixpkgs.nixlore.dev> <236780.patch.94a367224c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236780#discussion_r1231500425
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -36,13 +35,13 @@ let
> [...]
> +  version = "1.4.4";
>  
>    src = fetchFromGitHub {
>      owner = "mamba-org";
>      repo = "mamba";
>      rev = "micromamba-" + version;
> -    sha256 = "sha256-KGlH5i/lI6c1Jj1ttAOrip8BKECaea5D202TJMcFDmM=";
> +    sha256 = "sha256-Z6hED0fiXzEKpVm8tUBR9ynqWCvHGXkXHzAXbbWlq9Y=";

```suggestion
    hash = "sha256-Z6hED0fiXzEKpVm8tUBR9ynqWCvHGXkXHzAXbbWlq9Y=";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udis86: 1.7.2 -> unstable-2014-12-25, patch for python3 builds
Date: Wed, 23 Mar 2022 04:10:10 +0000
Message-ID: <165177.rc832830211@nixpkgs.nixlore.dev>
In-Reply-To: <165177.patch.d0f7b4d118ce@nixpkgs.nixlore.dev>
References: <165177@nixpkgs.nixlore.dev> <165177.patch.d0f7b4d118ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165177#discussion_r832830211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/udis86/default.nix b/pkgs/development/tools/udis86/default.nix
> @@ -1,17 +1,31 @@
> [...]
> +  version = "unstable-2014-12-25";
>  
>    src = fetchFromGitHub {
>      owner = "vmt";
> -    repo = "udis86";
> -    rev = "v${version}";
> -    sha256 = "0c60zwimim6jrm4saw36s38w5sg5v8n9mr58pkqmjrlf7q9g6am1";
> +    repo = pname;

```suggestion
    repo = "udis86";
```

From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isso: 0.12.6.2 -> 0.13.0
Date: Mon, 22 May 2023 16:24:17 +0000
Message-ID: <233399.rc1200746690@nixpkgs.nixlore.dev>
In-Reply-To: <233399.patch.1ebed52d627d@nixpkgs.nixlore.dev>
References: <233399@nixpkgs.nixlore.dev> <233399.patch.1ebed52d627d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233399#discussion_r1200746690
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -33,16 +43,19 @@ with python3Packages; buildPythonApplication rec {
> [...]
>  
>    nativeBuildInputs = [
>      cffi
> +    sphinxHook
>      nodejs
>    ];
>  
> +  NODE_PATH = "$nodeDependencies";

```suggestion
  NODE_PATH = "$npmDeps";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcoredbg: 2.0.0-895 -> 2.2.0-961
Date: Wed, 08 Mar 2023 10:09:24 +0000
Message-ID: <217815.rc1129213647@nixpkgs.nixlore.dev>
In-Reply-To: <217815.patch.c0a2b57e200e@nixpkgs.nixlore.dev>
References: <217815@nixpkgs.nixlore.dev> <217815.patch.c0a2b57e200e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217815#discussion_r1129213647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -1,45 +1,44 @@
> [...]
> +  dotnet-sdk = dotnetCorePackages.sdk_7_0;
>  
>    src = fetchFromGitHub {
>      owner = "Samsung";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-zOfChuNjD6py6KD1AmN5DgCGxD2YNH9gTyageoiN8PU=";
> +    sha256 = hash;

```suggestion
    inherit hash;
```

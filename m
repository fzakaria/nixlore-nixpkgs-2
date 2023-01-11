From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 3.9.0 -> 3.9.2
Date: Wed, 11 Jan 2023 16:55:01 +0000
Message-ID: <210181.rc1067234271@nixpkgs.nixlore.dev>
In-Reply-To: <210181.r1244273172@nixpkgs.nixlore.dev>
References: <210181@nixpkgs.nixlore.dev> <210181.r1244273172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210181#discussion_r1067234271
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
> @@ -24,15 +24,15 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner  = pname;
>      repo   = pname;
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-GwbcrDsfxs5qRQJozhK/+n3W3NlO39g7pzxL9iIiDfU=";
> +    sha256 = "sha256-cdZI2kwR3zzS6eiiXGpeHIp+kgPCPEsTOSTV60pODTM=";

```suggestion
    hash = "sha256-cdZI2kwR3zzS6eiiXGpeHIp+kgPCPEsTOSTV60pODTM=";
```

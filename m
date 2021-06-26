From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 0.1.21 -> weekly.2021.25
Date: Sat, 26 Jun 2021 16:52:44 +0000
Message-ID: <128197.rc659191951@nixpkgs.nixlore.dev>
In-Reply-To: <128197.patch.e73b32f1c51d@nixpkgs.nixlore.dev>
References: <128197@nixpkgs.nixlore.dev> <128197.patch.e73b32f1c51d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128197#discussion_r659191951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -4,32 +4,33 @@ assert stdenv.hostPlatform.isUnix -> upx != null;
> [...]
> +  version = "unstable-2021-06-21";
>  
>    src = fetchFromGitHub {
>      owner = "vlang";
>      repo = "v";
> -    rev = version;
> -    sha256 = "0npd7a7nhd6r9mr99naib9scqk30209hz18nxif27284ckjbl4fk";
> +    rev = "weekly.2021.25";

```suggestion
    rev = version;
```

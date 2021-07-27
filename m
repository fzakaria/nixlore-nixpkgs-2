From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/{X11/video/virtualization} replace name with pname&version
Date: Tue, 27 Jul 2021 18:39:49 +0000
Message-ID: <131688.rc677706170@nixpkgs.nixlore.dev>
In-Reply-To: <131688.patch.b8c370fedfb1@nixpkgs.nixlore.dev>
References: <131688@nixpkgs.nixlore.dev> <131688.patch.b8c370fedfb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131688#discussion_r677706170
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xmagnify/default.nix b/pkgs/tools/X11/xmagnify/default.nix
> @@ -1,12 +1,13 @@
> [...]
> +  pname = "xmagnify";
> +  version = "0.1.0";
>  
>    src = fetchFromGitLab {
>      owner = "amiloradovsky";
>      repo = "magnify";
> -    rev = "0.1.0";  # 56da280173e9d0bd7b3769e07ba485cb4db35869
> +    rev = version;  # 56da280173e9d0bd7b3769e07ba485cb4db35869

```suggestion
    rev = version;
```

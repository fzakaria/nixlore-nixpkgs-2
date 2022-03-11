From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:06:21 +0000
Message-ID: <163582.rc824858080@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.fca3e2ac9368@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.fca3e2ac9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824858080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/editorconfig/default.nix b/pkgs/development/python-modules/editorconfig/default.nix
> @@ -1,20 +1,22 @@
> [...]
> +    repo = "editorconfig-core-py";
>      rev = "1a8fb62b9941fded9e4fb83a3d0599427f5484cb"; # Not tagged
> -    sha256 = "0vx8rl7kii72965jsi01mdsz9rfi1q9bwy13x47iaqm6rmcwc1rb";
> +    sha256 = "sha256-KwfGWc2mYhUP6SN4vhIO0eX0dasBRC2LSeLEOA/NqG8=";
> +    fetchSubmodules = true; # to ensure test submodule is available
>    };
>  
> +

```suggestion
```

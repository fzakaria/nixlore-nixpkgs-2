From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.10.3 -> 0.10.4
Date: Sat, 28 Jan 2023 19:19:37 +0000
Message-ID: <212824.rc1089797835@nixpkgs.nixlore.dev>
In-Reply-To: <212824.patch.0578fc09f9ce@nixpkgs.nixlore.dev>
References: <212824@nixpkgs.nixlore.dev> <212824.patch.0578fc09f9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212824#discussion_r1089797835
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/igraph/default.nix b/pkgs/development/python-modules/igraph/default.nix
> @@ -10,15 +10,15 @@
> [...]
> +  version = "0.10.4";
>  
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "igraph";
>      repo = "python-igraph";
>      rev = version;

```suggestion
    rev = "refs/tags/${version}";
```

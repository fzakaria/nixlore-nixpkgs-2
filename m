From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Mon, 14 Mar 2022 17:49:59 +0000
Message-ID: <163582.rc826227912@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.fca3e2ac9368@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.fca3e2ac9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r826227912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/editorconfig/default.nix b/pkgs/development/python-modules/editorconfig/default.nix
> @@ -1,18 +1,19 @@
> [...]
>  
> -  # fetchgit used to ensure test submodule is available
> -  src = fetchgit {
> -    url = "https://github.com/editorconfig/editorconfig-core-py";
> +  src = fetchFromGitHub {
> +    owner = "editorconfig";
> +    repo = "editorconfig-core-py";
>      rev = "1a8fb62b9941fded9e4fb83a3d0599427f5484cb"; # Not tagged

```suggestion
    rev = "v${version}";
```

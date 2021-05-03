From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytmx: 3.24.0 -> 3.25.0
Date: Mon, 03 May 2021 09:07:09 +0000
Message-ID: <121485.rc624965014@nixpkgs.nixlore.dev>
In-Reply-To: <121485.patch.72d3d6756eef@nixpkgs.nixlore.dev>
References: <121485@nixpkgs.nixlore.dev> <121485.patch.72d3d6756eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121485#discussion_r624965014
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -5,20 +5,27 @@
> [...]
>  
>    src = fetchFromGitHub {
>      # The release was not git tagged.
>      owner = "bitcraft";
>      repo = "PyTMX";
> -    rev = "eb96efea30d57b731654b2a167d86b8b553b147d";
> -    sha256 = "1g1j4w75zw76p5f8m5v0hdigdlva2flf0ngyk8nvqcwzcl5vq5wc";
> +    rev = "070680418e832e1d85643e13fcd0f577d7ca6798";

```suggestion
    rev = version;
```

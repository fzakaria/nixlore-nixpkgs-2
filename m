From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passerine: init at 0.9.2
Date: Tue, 01 Jun 2021 16:00:37 +0000
Message-ID: <119054.rc643240417@nixpkgs.nixlore.dev>
In-Reply-To: <119054.patch.766e933d9c77@nixpkgs.nixlore.dev>
References: <119054@nixpkgs.nixlore.dev> <119054.patch.766e933d9c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119054#discussion_r643240417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/passerine/default.nix b/pkgs/development/compilers/passerine/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "passerine";
> +  version = "0.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "vrtbl";
> +    repo = "passerine";
> +    rev = "v${version}";
> +    sha256 = "sha256-/QzqKLkxAVqvTY4Uft1qk7nJat6nozykB/4X1YGqu/I=";

```suggestion
    sha256 = "1rsyc7197pzvyvrfmh8izlx8xbxil24xc7ck4xnka3d2f00cd4dd";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-libvirt: 0.6.1.4.2017-11-08-unstable -> 0.6.1.5
Date: Tue, 03 Nov 2020 02:34:03 +0000
Message-ID: <102533.rc516398528@nixpkgs.nixlore.dev>
In-Reply-To: <102533.patch.8db180fe8e3f@nixpkgs.nixlore.dev>
References: <102533@nixpkgs.nixlore.dev> <102533.patch.8db180fe8e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102533#discussion_r516398528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
> @@ -1,26 +1,26 @@
> [...]
> -  src = fetchgit {
> -    url = "git://git.annexia.org/git/ocaml-libvirt.git";
> -    rev = rev;
> -    sha256 = "0vxgx1n58fp4qmly6i5zxiacr7303127d6j78a295xin1p3a8xcw";
> +  src = fetchFromGitLab {
> +    owner = "libvirt";
> +    repo = "libvirt-ocaml";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```

Shouldn't this just be the long of my change?

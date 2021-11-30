From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: init at 0.8.0
Date: Tue, 30 Nov 2021 18:44:58 +0000
Message-ID: <147538.rc759564735@nixpkgs.nixlore.dev>
In-Reply-To: <147538.patch.c991427e19a9@nixpkgs.nixlore.dev>
References: <147538@nixpkgs.nixlore.dev> <147538.patch.c991427e19a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147538#discussion_r759564735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  # building from source with Ninja attempts to access network, so use PyPI wheel instead
> +  src = fetchPypi {
> +    inherit pname format;
> +    version = "${version}-202111251823";
> +    python = "py3";
> +    dist = "py3";
> +    sha256 = "sha256:06fgx3662xv1cndy1flznhn3a25kqb70l5j0bk2vks024kjn96z6";

```suggestion
    sha256 = "06fgx3662xv1cndy1flznhn3a25kqb70l5j0bk2vks024kjn96z6";
```

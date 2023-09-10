From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Sun, 10 Sep 2023 23:12:53 +0000
Message-ID: <252218.rc1320882951@nixpkgs.nixlore.dev>
In-Reply-To: <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1320882951
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "OpenUSD";
> +  version = "23.08";
> +  src = fetchFromGitHub {
> +    owner = "PixarAnimationStudios";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-3wM6stJnpznTU7Lb0vAdeO0/cr8n9rhvPZgT7PGAe04=";

I get a different hash? You could be building an old version in your cache.

```suggestion
    hash = "sha256-EDc+XQZeq5WbRKgzwMgD6Q7/wiL/Vc0ls2OKeOCjVQ8=";
```

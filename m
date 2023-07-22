From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.barcodenumber: init at 0.5.0
Date: Sat, 22 Jul 2023 04:15:58 +0000
Message-ID: <242577.rc1271241255@nixpkgs.nixlore.dev>
In-Reply-To: <242577.patch.12d03eed2a43@nixpkgs.nixlore.dev>
References: <242577@nixpkgs.nixlore.dev> <242577.patch.12d03eed2a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242577#discussion_r1271241255
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/barcodenumber/default.nix b/pkgs/development/python-modules/barcodenumber/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +,
> +}:
> +buildPythonPackage rec {
> +  pname = "barcodenumber";
> +  version = "0.2.1";
> +  format = "setuptools";
> +
> +  # bitbucked repo is no longer public or does no longer exist

```suggestion
  # Bitbucket repo is no longer public or does no longer exist
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flare-floss: init at 1.7.0
Date: Wed, 21 Apr 2021 00:35:31 +0000
Message-ID: <120001.rc617123220@nixpkgs.nixlore.dev>
In-Reply-To: <120001.patch.8e013f3fa887@nixpkgs.nixlore.dev>
References: <120001@nixpkgs.nixlore.dev> <120001.patch.8e013f3fa887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120001#discussion_r617123220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vivisect/default.nix b/pkgs/development/python-modules/vivisect/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, fetchPypi
> +, pyasn1
> +, pyasn1-modules
> +, cxxfilt
> +, msgpack
> +, pycparser
> +}:
> +buildPythonPackage rec {

```suggestion
}:

buildPythonPackage rec {
```

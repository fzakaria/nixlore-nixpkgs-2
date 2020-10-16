From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyatv: move pytestCheckHook to checkInputs
Date: Fri, 16 Oct 2020 07:05:29 +0000
Message-ID: <100499.rc506106245@nixpkgs.nixlore.dev>
In-Reply-To: <100499.patch.f0719a0115e6@nixpkgs.nixlore.dev>
References: <100499@nixpkgs.nixlore.dev> <100499.patch.f0719a0115e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100499#discussion_r506106245
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
> @@ -31,6 +36,8 @@ buildPythonPackage rec {
>      protobuf
>      cryptography
>      netifaces
> +    zeroconf
> +    pytestCheckHook

```suggestion
    pytestCheckHook
```
this should be in checkInputs

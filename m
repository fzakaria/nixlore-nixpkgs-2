From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 14 Apr 2023 15:37:33 +0000
Message-ID: <212795.rc1166989989@nixpkgs.nixlore.dev>
In-Reply-To: <212795.patch.f5f80fa89c89@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.patch.f5f80fa89c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1166989989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -50,8 +52,10 @@ buildPythonPackage rec {
>      cffi
>    ] ++ [
>      rustPlatform.cargoSetupHook

```suggestion
```

Move this to `buildInputs`.

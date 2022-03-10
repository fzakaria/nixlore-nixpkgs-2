From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] soundfile: Fix build on aarch64-darwin
Date: Thu, 10 Mar 2022 12:28:30 +0000
Message-ID: <161668.rc823666245@nixpkgs.nixlore.dev>
In-Reply-To: <161668.patch.cc7fe816c31d@nixpkgs.nixlore.dev>
References: <161668@nixpkgs.nixlore.dev> <161668.patch.cc7fe816c31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161668#discussion_r823666245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundfile/default.nix b/pkgs/development/python-modules/soundfile/default.nix
> @@ -12,29 +13,38 @@
>  buildPythonPackage rec {
>    pname = "soundfile";
>    version = "0.10.3.post1";
> +  # https://github.com/bastibe/PySoundFile/issues/157

```suggestion
  # https://github.com/bastibe/python-soundfile/issues/157
```

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossplane: init at 0.5.7
Date: Mon, 09 May 2022 06:29:56 +0000
Message-ID: <172105.rc867669299@nixpkgs.nixlore.dev>
In-Reply-To: <172105.patch.fb3d02563a31@nixpkgs.nixlore.dev>
References: <172105@nixpkgs.nixlore.dev> <172105.patch.fb3d02563a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172105#discussion_r867669299
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crossplane/default.nix b/pkgs/development/python-modules/crossplane/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "crossplane";
> +  version = "0.5.7";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.5.7";

  src = fetchFromGitHub {
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvm: init at 0.7.0
Date: Thu, 26 Nov 2020 18:24:10 +0000
Message-ID: <101728.rc531181006@nixpkgs.nixlore.dev>
In-Reply-To: <101728.patch.2eafe0ca1c30@nixpkgs.nixlore.dev>
References: <101728@nixpkgs.nixlore.dev> <101728.patch.2eafe0ca1c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101728#discussion_r531181006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tvm/default.nix b/pkgs/development/compilers/tvm/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tvm";
> +  version = "0.7.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.7.0";

  src = fetchFromGitHub {
```

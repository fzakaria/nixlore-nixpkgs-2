From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opustags: init at 1.3.0
Date: Sat, 24 Oct 2020 18:53:02 +0000
Message-ID: <101536.rc511502592@nixpkgs.nixlore.dev>
In-Reply-To: <101536.patch.af0eab7a7958@nixpkgs.nixlore.dev>
References: <101536@nixpkgs.nixlore.dev> <101536.patch.af0eab7a7958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101536#discussion_r511502592
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/opustags/default.nix b/pkgs/applications/audio/opustags/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, cmake, pkgconfig, libogg, fetchFromGitHub, libiconv }:
> +stdenv.mkDerivation rec {
> +  name = "opustags";

```suggestion
  pname = "opustags";
```

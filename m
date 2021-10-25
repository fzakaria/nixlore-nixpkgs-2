From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpptoml: init at 0.4.0
Date: Mon, 25 Oct 2021 07:08:41 +0000
Message-ID: <142830.rc735312122@nixpkgs.nixlore.dev>
In-Reply-To: <142830.patch.43917084766a@nixpkgs.nixlore.dev>
References: <142830@nixpkgs.nixlore.dev> <142830.patch.43917084766a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142830#discussion_r735312122
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpptoml/default.nix b/pkgs/development/libraries/cpptoml/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cpptoml";
> +  version = "0.4.0";

```suggestion
  version = "0.1.1";
```
I see no 0.4.0 version on https://github.com/skystrife/cpptoml/tags.

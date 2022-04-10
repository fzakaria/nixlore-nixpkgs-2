From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add espeakup and pyttsx3 packages
Date: Sun, 10 Apr 2022 07:08:44 +0000
Message-ID: <168089.rc846727192@nixpkgs.nixlore.dev>
In-Reply-To: <168089.patch.7f18336a7b96@nixpkgs.nixlore.dev>
References: <168089@nixpkgs.nixlore.dev> <168089.patch.7f18336a7b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168089#discussion_r846727192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyttsx3/default.nix b/pkgs/development/python-modules/pyttsx3/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +python3Packages.buildPythonPackage rec {
> +  pname = "pyttsx3";
> +  version = "2.90";
> +  format = "wheel";
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "a585b6d8cffc19bd92db1e0ccbd8aa9c6528dd2baa5a47045d6fed542a44aa19";
> +    format = "wheel";

You can use `inherit format;` here to avoid repetition.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soco: fixup and adopt
Date: Wed, 09 Dec 2020 04:22:50 +0000
Message-ID: <106405.rc538995402@nixpkgs.nixlore.dev>
In-Reply-To: <106405.patch.13b73ddeb0e9@nixpkgs.nixlore.dev>
References: <106405@nixpkgs.nixlore.dev> <106405.patch.13b73ddeb0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106405#discussion_r538995402
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
> @@ -1,29 +1,54 @@
> [...]
>  buildPythonPackage rec {
>    pname = "soco";
>    version = "0.20";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "929d4fae20b32efc08bb9985798c592aa7268162885541513eddbff0a757418f";
> +  src = fetchFromGitHub {

Add a comment, that PyPi does not contain the necessary test data.

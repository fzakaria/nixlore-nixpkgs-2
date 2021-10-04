From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pep8-naming: 0.11.1 -> 0.12.1
Date: Mon, 04 Oct 2021 14:09:28 +0000
Message-ID: <140097.rc721402475@nixpkgs.nixlore.dev>
In-Reply-To: <140097.patch.7898c4fe83f4@nixpkgs.nixlore.dev>
References: <140097@nixpkgs.nixlore.dev> <140097.patch.7898c4fe83f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140097#discussion_r721402475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pep8-naming/default.nix b/pkgs/development/python-modules/pep8-naming/default.nix
> @@ -9,21 +9,13 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0937rnk3c2z1jkdmbw9hfm80p5k467q7rqhn6slfiprs4kflgpd1";
> +    sha256 = "sha256-uyRVlHdX0WKqTK1V26TOApAFzRaS8omaIdUdhjDKeEE=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

https://github.com/NixOS/nixpkgs/pull/140487

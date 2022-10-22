From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 22.8.0 -> 22.10.0
Date: Sat, 22 Oct 2022 23:14:39 +0000
Message-ID: <194899.rc1002596819@nixpkgs.nixlore.dev>
In-Reply-To: <194899.patch.2bbee7441831@nixpkgs.nixlore.dev>
References: <194899@nixpkgs.nixlore.dev> <194899.patch.2bbee7441831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194899#discussion_r1002596819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -64,6 +69,9 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      click
> +    hatchling
> +    hatch-fancy-pypi-readme
> +    hatch-vcs

Those go into nativeBuildInputs. Can we get away with removing hatch-fancy-pypi-readme ?

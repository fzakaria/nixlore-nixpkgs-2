From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pybind11: 2.6.2 -> 2.7.0
Date: Wed, 21 Jul 2021 23:31:19 +0000
Message-ID: <130975.rc674410540@nixpkgs.nixlore.dev>
In-Reply-To: <130975.patch.2621c1f199f7@nixpkgs.nixlore.dev>
References: <130975@nixpkgs.nixlore.dev> <130975.patch.2621c1f199f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130975#discussion_r674410540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -14,23 +14,15 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "1lsacpawl2gb5qlh0cawj9swsyfbwhzhwiv6553a7lsigdbadqpy";
> +    sha256 = "sha256-iEXoNTsfsDq79bKV7A4aOCHr11rT/cqnyLghEtGsaks=";
>    };
>  
> -  patches = [
> -    # fix pybind11Config.cmake
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.alectryon: 1.3.1 -> 1.4.0
Date: Thu, 21 Oct 2021 09:18:08 +0000
Message-ID: <141740.rc733483453@nixpkgs.nixlore.dev>
In-Reply-To: <141740.patch.536c98518720@nixpkgs.nixlore.dev>
References: <141740@nixpkgs.nixlore.dev> <141740.patch.536c98518720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141740#discussion_r733483453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alectryon/default.nix b/pkgs/development/python-modules/alectryon/default.nix
> @@ -4,20 +4,13 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256:0mca25jv917myb4n91ccpl5fz058aiqsn8cniflwfw5pp6lqnfg7";
> +    sha256 = "00cxzfifvgcf3d3s8lsj1yxcwyf3a1964p86fj7b42q8pa0b4r3i";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

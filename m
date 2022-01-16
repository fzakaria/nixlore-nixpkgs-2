From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tempest: remove unittest2 requirement
Date: Sun, 16 Jan 2022 18:21:04 +0000
Message-ID: <155057.rc785478078@nixpkgs.nixlore.dev>
In-Reply-To: <155057.rc785250630@nixpkgs.nixlore.dev>
References: <155057@nixpkgs.nixlore.dev> <155057.rc785250630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155057#discussion_r785478078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -36,6 +36,14 @@ buildPythonApplication rec {
>      sha256 = "0521d3042360c0fb469b16f99174a9abddbae8a2d2a81268cfc664f1ccfdd0f9";
>    };
>  
> +  patches = [
> +    # remove need for unittest2
> +    (fetchpatch {
> +      url = "https://github.com/openstack/tempest/pull/32/commits/cd3745c27b7d8fcdaffc72b965a3d803d9ee12c2.patch";

Openstack does not work with pull requests. You need to go through their lovely Gerrit and unless you know someone to poke about the change, no one probably looks at it.

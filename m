From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tempest: remove unittest2 requirement
Date: Sat, 15 Jan 2022 01:26:49 +0000
Message-ID: <155057.rc785250630@nixpkgs.nixlore.dev>
In-Reply-To: <155057.patch.f56bff760abd@nixpkgs.nixlore.dev>
References: <155057@nixpkgs.nixlore.dev> <155057.patch.f56bff760abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155057#discussion_r785250630
X-GitHub-Login: dotlambda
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

```suggestion
      url = "https://github.com/openstack/tempest/commit/cd3745c27b7d8fcdaffc72b965a3d803d9ee12c2.patch";
```

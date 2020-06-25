From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:31:58 +0000
Message-ID: <91523.rc445874446@nixpkgs.nixlore.dev>
In-Reply-To: <91523.patch.254c2fb8d0b4@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev> <91523.patch.254c2fb8d0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r445874446
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
> @@ -0,0 +1,86 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,
> +
> +  cmake,
> +
> +  dxflib,

usually see
```suggestion
, fetchFromGitHub

, cmake,

, dxflib
```

also the newlines look kind of odd...

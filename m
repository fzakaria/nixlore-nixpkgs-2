From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:58:02 +0000
Message-ID: <91523.rc445882994@nixpkgs.nixlore.dev>
In-Reply-To: <91523.rc445874446@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev> <91523.rc445874446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r445882994
X-GitHub-Login: nh2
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

Personally I believe that trailing `,` (as Python does) is better, because it is more diff-friendly (creating less merge conflicts) and that nixpkgs should move to that approach overall.

But maybe it's better to do that in a mass refactor, so I'll switch it here.

I used the newlines so that I can easily alphabetically sort deps but don't mix in higher-level things like `fetch*` and `cmake` into it.

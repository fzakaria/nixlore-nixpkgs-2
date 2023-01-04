From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: Generate egg-info
Date: Wed, 04 Jan 2023 21:41:11 +0000
Message-ID: <208522.rc1061905410@nixpkgs.nixlore.dev>
In-Reply-To: <208522.rc1061751808@nixpkgs.nixlore.dev>
References: <208522@nixpkgs.nixlore.dev> <208522.rc1061751808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208522#discussion_r1061905410
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/vtk.egg-info b/pkgs/development/libraries/vtk/vtk.egg-info
> @@ -0,0 +1,4 @@
> +Metadata-Version: 2.1
> +Version: @VTK_VER@
> +Summary: VTK is an open-source toolkit for 3D computer graphics, image processing, and visualization
> +Platform: UNKNOWN

I doubt it; regardless `UNKNOWN` is the value I have seen in other `egg-info` files in the wild so I would feel better not deviating.

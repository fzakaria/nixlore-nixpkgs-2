From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: Generate egg-info
Date: Wed, 04 Jan 2023 18:01:10 +0000
Message-ID: <208522.rc1061751808@nixpkgs.nixlore.dev>
In-Reply-To: <208522.patch.06ca784b2593@nixpkgs.nixlore.dev>
References: <208522@nixpkgs.nixlore.dev> <208522.patch.06ca784b2593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208522#discussion_r1061751808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/vtk.egg-info b/pkgs/development/libraries/vtk/vtk.egg-info
> @@ -0,0 +1,4 @@
> +Metadata-Version: 2.1
> +Version: @VTK_VER@
> +Summary: VTK is an open-source toolkit for 3D computer graphics, image processing, and visualization
> +Platform: UNKNOWN

Is this field important? We could fill it with nix.

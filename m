From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Thu, 14 Sep 2023 20:06:06 +0000
Message-ID: <245433.rc1326460278@nixpkgs.nixlore.dev>
In-Reply-To: <245433.rc1275677676@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev> <245433.rc1275677676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#discussion_r1326460278
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -18,37 +18,14 @@
> [...]
> -          # For Darwin, OSG doesn't build some plugins as they're redundant with QuickTime.
> -          # OpenMW doesn't like this, and expects them to be there. Apply their patch for it.
> -          name = "darwin-osg-plugins-fix.patch";
> -          url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/0abe3c9c3858211028d881d7706813d606335f72/macos/osg.patch";
> -          sha256 = "sha256-/CLRZofZHot8juH78VG1/qhTHPhy5DoPMN+oH8hC58U=";
> -        })
> -      ];
> -    });

As I mentioned in the description (though not very prominently) the [diff to upstream](https://github.com/OpenMW/osg/compare/3.6...openscenegraph:OpenSceneGraph:OpenSceneGraph-3.6) is virtually nonexistent.

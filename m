From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add meshio, expose gmsh python api, add exdown, and add pygmsh
Date: Fri, 27 Nov 2020 22:11:39 +0000
Message-ID: <100135.rc531796775@nixpkgs.nixlore.dev>
In-Reply-To: <100135.rc531793540@nixpkgs.nixlore.dev>
References: <100135@nixpkgs.nixlore.dev> <100135.rc531793540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100135#discussion_r531796775
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gmsh/fix_paths.patch b/pkgs/development/python-modules/gmsh/fix_paths.patch
> @@ -0,0 +1,12 @@
> +diff --exclude '*~' -ruN a/gmsh.py b/gmsh.py                                                         
> +--- a/gmsh.py
> ++++ b/gmsh.py
> +@@ -25,7 +25,7 @@
> + __version__ = GMSH_API_VERSION
> + 
> + oldsig = signal.signal(signal.SIGINT, signal.SIG_DFL)
> +-libdir = os.path.dirname(os.path.realpath(__file__))

I don't follow, can you elaborate?

From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: install with python3Packages.requests, fixes #97250
Date: Sat, 10 Apr 2021 13:07:20 +0000
Message-ID: <118987.rc611043150@nixpkgs.nixlore.dev>
In-Reply-To: <118987.rc611017294@nixpkgs.nixlore.dev>
References: <118987@nixpkgs.nixlore.dev> <118987.rc611017294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118987#discussion_r611043150
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -63,6 +65,7 @@ stdenv.mkDerivation rec {
>      ++ optional cudaSupport cudatoolkit
>      ++ optional colladaSupport opencollada
>      ++ optional spaceNavSupport libspnav;
> +  propagatedBuildInputs = with python3Packages; [ numpy requests ];

Thanks @gebner, I've changed accordingly.

From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypipe: 0.8.1 -> 0.8.2
Date: Sun, 05 Dec 2021 10:10:34 +0000
Message-ID: <148600.rc762539482@nixpkgs.nixlore.dev>
In-Reply-To: <148600.rc762495412@nixpkgs.nixlore.dev>
References: <148600@nixpkgs.nixlore.dev> <148600.rc762495412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148600#discussion_r762539482
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/waypipe/default.nix b/pkgs/applications/networking/remote/waypipe/default.nix
> @@ -5,14 +5,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "waypipe-unstable";

Right, it's a 0.x release but upstream now considers it "relatively stable":
> This program is now relatively stable, with no large changes to the
command line interface or wire format expected


Sources:
- https://gitlab.freedesktop.org/mstoeckl/waypipe/-/blob/ffd2d4379e481372ca6240f4b3bcedbd943dec4c/README.md#status
- https://gitlab.freedesktop.org/mstoeckl/waypipe/-/commit/ca1ca9440619e4a97012792a0a202b763d005f11

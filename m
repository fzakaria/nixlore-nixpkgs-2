From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 31 May 2020 18:40:21 +0000
Message-ID: <89192.rc432972841@nixpkgs.nixlore.dev>
In-Reply-To: <89192.rc432969054@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.rc432969054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r432972841
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  puredata,
> +  libGL, libGLU, glew, freeglut, libv4l, libX11,
> +  file
> + }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gem";
> +  version = "unstable-2020-03-26";

I'd put this info in a comment

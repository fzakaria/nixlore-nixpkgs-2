From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodi.packages.pvr-iptvsimple: 7.4.2 -> 7.5.1
Date: Wed, 24 Mar 2021 12:00:03 +0000
Message-ID: <117430.rc600412671@nixpkgs.nixlore.dev>
In-Reply-To: <117430.patch.af6275a05b25@nixpkgs.nixlore.dev>
References: <117430@nixpkgs.nixlore.dev> <117430.patch.af6275a05b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117430#discussion_r600412671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/inputstream-ffmpegdirect/default.nix b/pkgs/applications/video/kodi-packages/inputstream-ffmpegdirect/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xbmc";
> +    repo = "inputstream.ffmpegdirect";
> +    rev = "${version}-${rel}";
> +    sha256 = "1ppvs6zybbi73zq1qh8klyhj99byh61c6nijmb1gd5yhg7cywf72";
> +  };
> +
> +  extraBuildInputs = [ bzip2 zlib kodi.ffmpeg ];

This is that all packages use the same ffmpeg?

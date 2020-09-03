From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-rtsp-server: fix pkgconfig includedir and libdir
Date: Thu, 03 Sep 2020 09:17:48 +0000
Message-ID: <97003.rc482832492@nixpkgs.nixlore.dev>
In-Reply-To: <97003.patch.f000c8a88433@nixpkgs.nixlore.dev>
References: <97003@nixpkgs.nixlore.dev> <97003.patch.f000c8a88433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97003#discussion_r482832492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  # To use split outputs, we need this so double prefix won't be used in the
> +  # pkg-config files

Could you move this just before the patch. And also add a link to the merge request so we can track when this will become unnecessary.

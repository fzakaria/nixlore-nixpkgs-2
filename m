From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] viper4linux-gui: init at unstable-2022-04-23
Date: Wed, 02 Mar 2022 14:10:11 +0000
Message-ID: <156461.rc817726137@nixpkgs.nixlore.dev>
In-Reply-To: <156461.patch.a91c02d3752d@nixpkgs.nixlore.dev>
References: <156461@nixpkgs.nixlore.dev> <156461.patch.a91c02d3752d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156461#discussion_r817726137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/viperfx/default.nix b/pkgs/development/libraries/gstreamer/viperfx/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, pkg-config
> +, wrapGAppsHook
> +, gst_all_1
> +, cmake
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "gst-plugins-viperfx";
> +  version = "2.1.0.a5c1b03";

Also unstable format.

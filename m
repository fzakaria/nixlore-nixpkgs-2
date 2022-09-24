From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gstreamermm: fix build against glib 2.68
Date: Sat, 24 Sep 2022 14:04:19 +0000
Message-ID: <192769.rc979250464@nixpkgs.nixlore.dev>
In-Reply-To: <192769.rc979247833@nixpkgs.nixlore.dev>
References: <192769@nixpkgs.nixlore.dev> <192769.rc979247833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192769#discussion_r979250464
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -10,9 +20,22 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    glibmm
> +    gst_all_1.gst-plugins-base
> +  ];
> +
> +  patches = [

Done.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Tue, 03 May 2022 11:23:17 +0000
Message-ID: <171274.rc863679360@nixpkgs.nixlore.dev>
In-Reply-To: <171274.patch.c9cb28e97cfe@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev> <171274.patch.c9cb28e97cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#discussion_r863679360
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -1,26 +1,62 @@
> [...]
> +    file
> +  ];
>  
> -  propagatedBuildInputs = [ glibmm gst_all_1.gst-plugins-base ];
> +  propagatedBuildInputs = [
> +    glibmm
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good

This does not actually seem to be used.

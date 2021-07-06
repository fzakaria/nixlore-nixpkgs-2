From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Tue, 06 Jul 2021 12:52:59 +0000
Message-ID: <129387.rc664526852@nixpkgs.nixlore.dev>
In-Reply-To: <129387.rc664520198@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.rc664520198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r664526852
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    # IPA and signing
> +    gnutls
> +    openssl
> +    boost
> +
> +    # gstreamer integration
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base

I believe so, yeah. Check out https://libcamera.org/getting-started.html#using-gstreamer-plugin

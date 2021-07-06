From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Tue, 06 Jul 2021 14:13:04 +0000
Message-ID: <129387.rc664594014@nixpkgs.nixlore.dev>
In-Reply-To: <129387.patch.6d8ce7e73f22@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.patch.6d8ce7e73f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r664594014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    # qcam integration
> +    qt5.qtbase
> +    qt5.qttools
> +    libtiff
> +
> +    # lttng tracing
> +    lttng-ust

```suggestion
    # core requirements
    python3Packages.pyyaml
    python3Packages.ply
    python3Packages.jinja2
    # IPA and signing
    gnutls
    openssl
    boost
    # gstreamer integration
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    # cam integration
    libevent
    # qcam integration
    qt5.qtbase
    qt5.qttools
    libtiff
    # lttng tracing
    lttng-ust
```

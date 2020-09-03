From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokosscreenNG: Init at 3.0.5
Date: Thu, 03 Sep 2020 07:25:48 +0000
Message-ID: <96297.rc482763343@nixpkgs.nixlore.dev>
In-Reply-To: <96297.rc479979598@nixpkgs.nixlore.dev>
References: <96297@nixpkgs.nixlore.dev> <96297.rc479979598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96297#discussion_r482763343
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27215,6 +27215,10 @@ in
>  
>    vokoscreen = libsForQt5.callPackage ../applications/video/vokoscreen { };
>  
> +  vokoscreen-ng = libsForQt5.callPackage ../applications/video/vokoscreen-ng {
> +    gstreamer = gst_all_1.gstreamer;

It seems that this has been lost…

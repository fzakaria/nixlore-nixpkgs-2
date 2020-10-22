From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Thu, 22 Oct 2020 10:31:17 +0000
Message-ID: <99345.rc510054627@nixpkgs.nixlore.dev>
In-Reply-To: <99345.rc509841507@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev> <99345.rc509841507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#discussion_r510054627
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pitivi/default.nix b/pkgs/applications/video/pitivi/default.nix
> @@ -127,7 +127,7 @@ in python3Packages.buildPythonApplication rec {
>      gst-plugins-bad
>      gst-plugins-ugly
>      gst-libav
> -    gst-validate
> +    gst-devtools
>    ]);

On 20.03 it works but not on 20.09/master, see:

See https://github.com/NixOS/nixpkgs/issues/89691#issuecomment-714398705

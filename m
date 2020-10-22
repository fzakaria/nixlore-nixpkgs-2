From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Thu, 22 Oct 2020 02:23:17 +0000
Message-ID: <99345.rc509840857@nixpkgs.nixlore.dev>
In-Reply-To: <99345.patch.7fddef376e31@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev> <99345.patch.7fddef376e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#discussion_r509840857
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -87,25 +89,27 @@ let
> [...]
> -      sha256 = "0l1f6kqcl04q7w12a2b4qibcvjz6gqhs0csdv2wbvfd6zndpjm6p";
> +      name = "gstreamer-srtobject-typecast-SRTO_LINGER-to-linger.patch";
> +      url = "https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/commit/84f8dbd932029220ee86154dd85b241911ea3891.patch";
> +      sha256 = "0596lvgi93sj3yn98grgmsrhnqhhq7fnjk91qi4xc6618fpqmp9x";
>      })
> -    ./fix_pkgconfig_includedir.patch
> -    # https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/merge_requests/1235
> -    ./opencv-4.3.patch

Remove this file?

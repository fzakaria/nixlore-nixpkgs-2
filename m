From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: init at 2.4.0
Date: Sat, 02 Jul 2022 02:48:37 +0000
Message-ID: <179851.rc912310973@nixpkgs.nixlore.dev>
In-Reply-To: <179851.patch.8dcdd419d110@nixpkgs.nixlore.dev>
References: <179851@nixpkgs.nixlore.dev> <179851.patch.8dcdd419d110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179851#discussion_r912310973
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/media-downloader/default.nix b/pkgs/applications/video/media-downloader/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cmake
> +    qt5.wrapQtAppsHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Qt/C++ GUI front end to youtube-dl";
> +    homepage = "https://github.com/mhogomchungu/media-downloader";
> +    license = with licenses; [ gpl2 gpl3 ];

https://github.com/mhogomchungu/media-downloader/blob/main/LICENSE.txt
I think it's [gpl2Plus](https://github.com/NixOS/nixpkgs/blob/aede85ad882a1b607d1820f211580cb3a4329080/lib/licenses.nix#L432)

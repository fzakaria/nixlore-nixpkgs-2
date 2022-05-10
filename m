From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.4.6 -> 31.0.0
Date: Tue, 10 May 2022 20:57:56 +0000
Message-ID: <172384.rc869674109@nixpkgs.nixlore.dev>
In-Reply-To: <172384.patch.0ae3ed37c198@nixpkgs.nixlore.dev>
References: <172384@nixpkgs.nixlore.dev> <172384.patch.0ae3ed37c198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172384#discussion_r869674109
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/mozconfig b/pkgs/applications/networking/browsers/palemoon/mozconfig
> @@ -20,8 +20,6 @@ ac_add_options --enable-strip
>  ac_add_options --enable-devtools
>  ac_add_options --enable-av1
>  
> -ac_add_options --disable-eme
> -ac_add_options --disable-webrtc

Only difference in required build flags that I could spot, the application to build wasn't renamed like in v30.

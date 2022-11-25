From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] kodi: addon updates
Date: Fri, 25 Nov 2022 20:56:15 +0000
Message-ID: <201836.rc1032684056@nixpkgs.nixlore.dev>
In-Reply-To: <201836.patch.28f6d03a43a1@nixpkgs.nixlore.dev>
References: <201836@nixpkgs.nixlore.dev> <201836.patch.28f6d03a43a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201836#discussion_r1032684056
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/a4ksubtitles/default.nix b/pkgs/applications/video/kodi/addons/a4ksubtitles/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "3.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "a4k-openproject";
>      repo = "a4kSubtitles";
>      rev = "${namespace}/${namespace}-${version}";
> -    sha256 = "0fg5mcvxdc3hqybp1spy7d1nnqirwhcvrblbwksikym9m3qgw2m5";
> +    sha256 = "sha256-t6oclFAOsUC+hFtw6wjRh1zl2vQfc7RKblVJpBPfE9w=";

works as intended (downloads subtitles only for videos in the library and not for those outside of the library)

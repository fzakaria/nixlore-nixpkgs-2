From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.video-thumbextractor: update to unstable and switch to ffmpeg_4
Date: Fri, 21 May 2021 10:39:02 +0000
Message-ID: <123881.rc636817739@nixpkgs.nixlore.dev>
In-Reply-To: <123881.rc636809284@nixpkgs.nixlore.dev>
References: <123881@nixpkgs.nixlore.dev> <123881.rc636809284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123881#discussion_r636817739
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -488,10 +488,10 @@ in
>        name = "video-thumbextractor";
>        owner = "wandenberg";
>        repo = "nginx-video-thumbextractor-module";
> -      rev = "0.9.0";
> -      sha256 = "1b0v471mzbcys73pzr7gpvzzhff0cva0l5ff32cv7z1v9c0ypji7";
> +      rev = "92b80642538eec4cfc98114dec5917b8d820e912";

I forgot to report what I wrote on the issue about ffmpeg 3: https://github.com/NixOS/nixpkgs/issues/120705#issuecomment-845820604

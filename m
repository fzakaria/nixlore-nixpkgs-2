From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.video-thumbextractor: update to unstable and switch to ffmpeg_4
Date: Fri, 21 May 2021 10:23:28 +0000
Message-ID: <123881.rc636809284@nixpkgs.nixlore.dev>
In-Reply-To: <123881.patch.b1dc7e5fba9b@nixpkgs.nixlore.dev>
References: <123881@nixpkgs.nixlore.dev> <123881.patch.b1dc7e5fba9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123881#discussion_r636809284
X-GitHub-Login: SuperSandro2000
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

Why did you change that?

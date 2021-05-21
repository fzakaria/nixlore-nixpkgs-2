From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.video-thumbextractor: update to unstable and switch to ffmpeg_4
Date: Fri, 21 May 2021 10:52:34 +0000
Message-ID: <123881.rc636825419@nixpkgs.nixlore.dev>
In-Reply-To: <123881.patch.b1dc7e5fba9b@nixpkgs.nixlore.dev>
References: <123881@nixpkgs.nixlore.dev> <123881.patch.b1dc7e5fba9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123881#discussion_r636825419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -488,10 +488,10 @@ in
> [...]
>        repo = "nginx-video-thumbextractor-module";
> -      rev = "0.9.0";
> -      sha256 = "1b0v471mzbcys73pzr7gpvzzhff0cva0l5ff32cv7z1v9c0ypji7";
> +      rev = "92b80642538eec4cfc98114dec5917b8d820e912";
> +      sha256 = "0a8d9ifryhhnll7k7jcsf9frshk5yhpsgz7zgxdmw81wbz5hxklc";
>      };
> -    inputs = [ pkgs.ffmpeg_3 ];
> +    inputs = [ pkgs.ffmpeg_4 ];

Why not
```suggestion
    inputs = [ pkgs.ffmpeg ];
```
?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 09 Sep 2022 09:21:47 +0000
Message-ID: <188002.rc966826127@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc955861019@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc955861019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r966826127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22836,7 +22836,7 @@ with pkgs;
>      withPerl = false;
>      # We don't use `with` statement here on purpose!
>      # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
> -    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];
> +    modules = [ nginxModules.brotli nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];

I don't think a release note is enough. This can easily be missed and most people are not aware of it and could only be noticed when nginx is already crashing. Also from search.nixos.org it is also not obvious when adding new plugins that there are already some installed by default.

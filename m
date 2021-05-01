From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg_2: mark as insecure
Date: Sat, 01 May 2021 18:47:57 +0000
Message-ID: <120582.rc624549456@nixpkgs.nixlore.dev>
In-Reply-To: <120582.patch.900fd5d09f73@nixpkgs.nixlore.dev>
References: <120582@nixpkgs.nixlore.dev> <120582.patch.900fd5d09f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120582#discussion_r624549456
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -17,7 +17,7 @@
>  # Darwin frameworks
>  , Cocoa, darwinFrameworks ? [ Cocoa ]
>  # Inherit generics
> -, branch, sha256, version, patches ? [], ...
> +, branch, sha256, version, patches ? [], knownVulnerabilities ? [ ], ...

Just `[]` for consistency?

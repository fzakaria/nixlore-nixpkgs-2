From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Fri, 10 Mar 2023 08:59:56 +0000
Message-ID: <220332.rc1132110868@nixpkgs.nixlore.dev>
In-Reply-To: <220332.patch.1fab86929f7d@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev> <220332.patch.1fab86929f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#discussion_r1132110868
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16846,8 +16848,6 @@ with pkgs;
>      ffmpeg = ffmpeg-headless;
>    };
>  
> -  pipewire-media-session = callPackage ../development/libraries/pipewire/media-session.nix {};

This should be a throw I think.

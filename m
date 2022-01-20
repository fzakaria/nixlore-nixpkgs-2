From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_5: init at 5.0
Date: Thu, 20 Jan 2022 06:18:19 +0000
Message-ID: <155484.rc788379899@nixpkgs.nixlore.dev>
In-Reply-To: <155484.rc788248846@nixpkgs.nixlore.dev>
References: <155484@nixpkgs.nixlore.dev> <155484.rc788248846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155484#discussion_r788379899
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/5.nix b/pkgs/development/libraries/ffmpeg/5.nix
> @@ -0,0 +1,15 @@
> +{ callPackage
> +# Darwin frameworks
> +, Cocoa, CoreMedia, VideoToolbox
> +, stdenv, lib

Done

From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.0.1
Date: Thu, 16 Mar 2023 15:36:16 +0000
Message-ID: <192465.rc1138897148@nixpkgs.nixlore.dev>
In-Reply-To: <192465.r1344111705@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev> <192465.r1344111705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465#discussion_r1138897148
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/upscaly/default.nix b/pkgs/applications/video/upscaly/default.nix
> @@ -0,0 +1,18 @@
> +{appimageTools, fetchurl}:
> +
> +appimageTools.wrapType2 rec {
> +  name = "upscayl";

Rename the file accordingly : /video/upscayl/default.nix

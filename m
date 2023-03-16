From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.0.1
Date: Thu, 16 Mar 2023 17:49:04 +0000
Message-ID: <192465.rc1139147848@nixpkgs.nixlore.dev>
In-Reply-To: <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev> <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465#discussion_r1139147848
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/upscayl/default.nix b/pkgs/applications/video/upscayl/default.nix
> @@ -0,0 +1,18 @@
> +{appimageTools, fetchurl}:

include lib
`{appimageTools, fetchurl, lib}:`

From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: init at 0.7.0
Date: Mon, 15 Mar 2021 11:34:19 +0000
Message-ID: <114221.rc594259433@nixpkgs.nixlore.dev>
In-Reply-To: <114221.patch.9d9603e3825b@nixpkgs.nixlore.dev>
References: <114221@nixpkgs.nixlore.dev> <114221.patch.9d9603e3825b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114221#discussion_r594259433
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -0,0 +1,53 @@
> +{ mkDerivationWith
> +, python3Packages
> +, lib
> +, wrapQtAppsHook
> +, qtbase
> +, ffmpeg

it would be nice if this argument list was sorted.

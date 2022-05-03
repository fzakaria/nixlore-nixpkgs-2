From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorestic: 1.5.8 -> 1.7.1
Date: Tue, 03 May 2022 03:25:41 +0000
Message-ID: <171303.rc863385681@nixpkgs.nixlore.dev>
In-Reply-To: <171303.patch.493c9e0d860c@nixpkgs.nixlore.dev>
References: <171303@nixpkgs.nixlore.dev> <171303.patch.493c9e0d860c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171303#discussion_r863385681
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/autorestic/default.nix b/pkgs/tools/backup/autorestic/default.nix
> @@ -28,5 +28,6 @@ buildGoModule rec {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ renesat ];
>      platforms = platforms.linux ++ platforms.darwin;

This could probably be removed this as the values that `platforms` defaults to what is currently, so this is somewhat redundant. I know it's not something touched in your changes, but since you have other cleanup changes it could be included.

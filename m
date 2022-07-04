From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-tod: 1.90.7+git20210222+tod1 -> 1.94.3+tod1
Date: Mon, 04 Jul 2022 17:18:41 +0000
Message-ID: <180145.rc913159873@nixpkgs.nixlore.dev>
In-Reply-To: <180145.patch.4d4856dd1736@nixpkgs.nixlore.dev>
References: <180145@nixpkgs.nixlore.dev> <180145.patch.4d4856dd1736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180145#discussion_r913159873
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
> @@ -38,5 +38,6 @@ stdenv.mkDerivation {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ valodim ];
> +    broken = true;

@Valodim I need to update `libfprint-tod` but this breaks `libfprint-2-tod1-vfs0090`. Checking the GitLab, I see that `libfprint-2-tod1-vfs0090` is also several versions behind. Can you please update the package and test it? I don't have the hardware to do so.

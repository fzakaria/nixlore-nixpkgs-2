From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-tod: 1.90.7+git20210222+tod1 -> 1.94.3+tod1
Date: Tue, 05 Jul 2022 15:01:29 +0000
Message-ID: <180145.rc913902195@nixpkgs.nixlore.dev>
In-Reply-To: <180145.rc913159873@nixpkgs.nixlore.dev>
References: <180145@nixpkgs.nixlore.dev> <180145.rc913159873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180145#discussion_r913902195
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
> @@ -38,5 +38,6 @@ stdenv.mkDerivation {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ valodim ];
> +    broken = true;

sadly, in practice the fingerprint reading was so slow that it fell out of use for me :(

I'll still try to do the update though, unless this causes conflicts with the `libfprint-tod` related to the below problem with goodix?

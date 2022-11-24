From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nnn:_4.6_=E2=86=92_4.7?=
Date: Thu, 24 Nov 2022 23:03:38 +0000
Message-ID: <202722.rc1031903083@nixpkgs.nixlore.dev>
In-Reply-To: <202722.patch.87b164689935@nixpkgs.nixlore.dev>
References: <202722@nixpkgs.nixlore.dev> <202722.patch.87b164689935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202722#discussion_r1031903083
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/nnn/default.nix b/pkgs/applications/file-managers/nnn/default.nix
> @@ -19,27 +19,27 @@
>  assert withIcons -> withNerdIcons == false;
>  assert withNerdIcons -> withIcons == false;
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

why is this being changed?

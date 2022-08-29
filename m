From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename "withX" option to "x11Support"
Date: Mon, 29 Aug 2022 23:52:59 +0000
Message-ID: <177832.rc957882676@nixpkgs.nixlore.dev>
In-Reply-To: <177832.rc899079040@nixpkgs.nixlore.dev>
References: <177832@nixpkgs.nixlore.dev> <177832.rc899079040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177832#discussion_r957882676
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -15,7 +15,7 @@
>  , libgccjit, targetPlatform, makeWrapper # native-comp params
>  , fetchFromSavannah
>  , systemd ? null
> -, withX ? !stdenv.isDarwin
> +, x11Support ? !stdenv.isDarwin

@adisbladis ping?

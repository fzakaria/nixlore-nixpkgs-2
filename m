From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Wed, 07 Jun 2023 14:12:37 +0000
Message-ID: <198613.rc1221672037@nixpkgs.nixlore.dev>
In-Reply-To: <198613.r1467786613@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.r1467786613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1221672037
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37203,6 +37203,8 @@ with pkgs;
>  
>    vhs = callPackage ../applications/misc/vhs { };
>  
> +  verovio = callPackage ../tools/audio/verovio { };

Please move it to the right place, `verovio` comes before `vhs`.

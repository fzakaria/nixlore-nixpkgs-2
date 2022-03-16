From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: split off helper functions into systemd-lib
Date: Wed, 16 Mar 2022 19:10:47 +0000
Message-ID: <164317.rc828358834@nixpkgs.nixlore.dev>
In-Reply-To: <164317.rc828280647@nixpkgs.nixlore.dev>
References: <164317@nixpkgs.nixlore.dev> <164317.rc828280647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164317#discussion_r828358834
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -235,4 +236,205 @@ in rec {
>        ''}
>      ''; # */
>  
> +  makeJobScript = name: text:

I'd like to reuse these functions (or something better that can be reused). Since I'd like to move forward with systemd in initramfs I wanted to make the minimal amount of changes while still allowing me to reuse functionality.

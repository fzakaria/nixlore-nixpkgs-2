From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thelounge: update publicity config
Date: Mon, 24 May 2021 16:14:12 +0000
Message-ID: <124262.rc638087807@nixpkgs.nixlore.dev>
In-Reply-To: <124262.patch.cbd38d2f98cb@nixpkgs.nixlore.dev>
References: <124262@nixpkgs.nixlore.dev> <124262.patch.cbd38d2f98cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124262#discussion_r638087807
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -1,25 +1,24 @@
>  { pkgs, lib, config, ... }:
>  
>  with lib;
> -
>  let

Not sure if I agree with this, to be honest. (I'm being told that `nixpkgs-fmt` was used to format the file, but I cannot reproduce the removal of this newline with the web demo, at least, maybe the web demo lags behind the current CLI build?)

Other than that, the formatting changes that were made look good.

(Not trying to discredit the author of this PR or `nixpkgs-fmt`, just wanted to bring this up since it was something I noticed.)

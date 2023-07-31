From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Mon, 31 Jul 2023 00:09:16 +0000
Message-ID: <246251.rc1278642537@nixpkgs.nixlore.dev>
In-Reply-To: <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1278642537
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,48 @@
> + { pkgs } :
> +
> +pkgs.stdenv.mkDerivation rec {

And following that first comment: this should be straight up `stdenv.mkDerivation` instead of `pkgs.stdenv.mkDerivation` (same with all your `pkgs.` references in here).

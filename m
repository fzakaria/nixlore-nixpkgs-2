From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Sun, 26 Dec 2021 14:29:51 +0000
Message-ID: <150488.rc775249233@nixpkgs.nixlore.dev>
In-Reply-To: <150488.rc775239788@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.rc775239788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r775249233
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +, bash

Oh yeah, makes sense after the change to `patchShebangs`

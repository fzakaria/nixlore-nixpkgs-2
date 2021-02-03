From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surface-control: init at 0.3.1-1
Date: Wed, 03 Feb 2021 09:09:28 +0000
Message-ID: <111690.rc569244226@nixpkgs.nixlore.dev>
In-Reply-To: <111690.patch.33cb47aed5a2@nixpkgs.nixlore.dev>
References: <111690@nixpkgs.nixlore.dev> <111690.patch.33cb47aed5a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111690#discussion_r569244226
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/surface-control/default.nix b/pkgs/applications/misc/surface-control/default.nix
> @@ -0,0 +1,23 @@
> +{ rustPlatform, fetchFromGitHub, lib }:

Style: put `lib` first.

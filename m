From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlaunch: init at 1.3.13
Date: Tue, 16 Nov 2021 18:27:56 +0000
Message-ID: <139411.rc750551286@nixpkgs.nixlore.dev>
In-Reply-To: <139411.rc716875071@nixpkgs.nixlore.dev>
References: <139411@nixpkgs.nixlore.dev> <139411.rc716875071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139411#discussion_r750551286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rlaunch/default.nix b/pkgs/applications/misc/rlaunch/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, pkgs

That is optional but pkgs needs to be dropped.

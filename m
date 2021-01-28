From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byrd: init at git-20200312
Date: Thu, 28 Jan 2021 00:01:18 +0000
Message-ID: <110831.rc565725511@nixpkgs.nixlore.dev>
In-Reply-To: <110831.rc565430358@nixpkgs.nixlore.dev>
References: <110831@nixpkgs.nixlore.dev> <110831.rc565430358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110831#discussion_r565725511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/byrd/default.nix b/pkgs/applications/terminal-emulators/byrd/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, vte, libconfig, glib, pkg-config }:

Yeah, it is new. The change was 18 days ago https://github.com/NixOS/nixpkgs/commit/c06b2b3d671da4847f950e7e9041920b40eca0bf#diff-b0739f44f25865ddf604159bdc99cc82f3c192f46b92215da2594d3e5747f0b0.

stdenv.lib is eventually removed and doing changes which introduce new occurrences of it are not allowed anymore.

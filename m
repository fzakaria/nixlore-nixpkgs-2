From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 5.6.4 -> 6.5.1
Date: Sat, 04 Jul 2020 16:23:48 +0000
Message-ID: <92103.rc449785979@nixpkgs.nixlore.dev>
In-Reply-To: <92103.patch.c1a3a55fe6ef@nixpkgs.nixlore.dev>
References: <92103@nixpkgs.nixlore.dev> <92103.patch.c1a3a55fe6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92103#discussion_r449785979
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jd-gui/default.nix b/pkgs/tools/security/jd-gui/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, jre, jdk, gradle, makeDesktopItem, perl, writeText, runtimeShell }:
> +{ stdenv, fetchFromGitHub, jre, jdk, gradle_5, makeDesktopItem, perl, writeText, runtimeShell }:

the gradle_5 pinning should probably be done in another commit

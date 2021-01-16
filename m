From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sat, 16 Jan 2021 11:10:27 +0000
Message-ID: <99330.rc558841075@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc548246306@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc548246306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r558841075
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,69 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, jdk

I'll set it to `jdk15` since that is now in master. This is relevant to your other comment below about whether it needs to be the same version as the user's project. It doesn't, but it does need to be >= to it. So if we had this at jdk 13, then jdk 15 projects wouldn't work.

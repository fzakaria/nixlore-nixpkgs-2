From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: init at 4.2.2
Date: Mon, 21 Sep 2020 07:01:21 +0000
Message-ID: <98204.rc491827063@nixpkgs.nixlore.dev>
In-Reply-To: <98204.rc491684557@nixpkgs.nixlore.dev>
References: <98204@nixpkgs.nixlore.dev> <98204.rc491684557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98204#discussion_r491827063
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, makeWrapper, jetbrains }:

Jetbrains is JDK11. As mentioned in the PR description, I tried with the normal jdk11 but I was unable to get past the splash screen (and the console output was entirely unhelpful, no errors or warnings at all).

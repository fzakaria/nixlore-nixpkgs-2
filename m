From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Thu, 09 Feb 2023 00:29:01 +0000
Message-ID: <215170.rc1100831085@nixpkgs.nixlore.dev>
In-Reply-To: <215170.rc1100820365@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.rc1100820365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1100831085
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -0,0 +1,84 @@
> +{ stdenv, lib, fetchFromGitHub, jdk11, makeDesktopItem, makeWrapper
> +, copyDesktopItems }:

In `nixfmt`'s opinion is 2 line but I can make a new line for each.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corerad: 1.1.1 -> 1.1.2
Date: Fri, 08 Apr 2022 13:23:42 +0000
Message-ID: <167551.rc846107632@nixpkgs.nixlore.dev>
In-Reply-To: <167551.patch.dbe9f8fdd539@nixpkgs.nixlore.dev>
References: <167551@nixpkgs.nixlore.dev> <167551.patch.dbe9f8fdd539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167551#discussion_r846107632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
> @@ -2,18 +2,16 @@
>  
>  buildGo118Module rec {

This should be ideally done in top-level.

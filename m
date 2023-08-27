From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sun, 27 Aug 2023 20:46:53 +0000
Message-ID: <251465.rc1306720581@nixpkgs.nixlore.dev>
In-Reply-To: <251465.rc1306562871@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.rc1306562871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1306720581
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cmakerc/default.nix b/pkgs/development/libraries/cmakerc/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, stdenv

Then use `stdenvNoCC` instead of `stdenv`.

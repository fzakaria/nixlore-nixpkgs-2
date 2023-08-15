From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immer: init at 0.8.0
Date: Tue, 15 Aug 2023 23:55:55 +0000
Message-ID: <248470.rc1295248522@nixpkgs.nixlore.dev>
In-Reply-To: <248470.patch.73187b798eab@nixpkgs.nixlore.dev>
References: <248470@nixpkgs.nixlore.dev> <248470.patch.73187b798eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248470#discussion_r1295248522
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/immer/default.nix b/pkgs/development/libraries/immer/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenv

Is there any C compilation happening? Or it is just a set of headers?

If gcc is not needed, then you can change this to `stdenvNoCC`

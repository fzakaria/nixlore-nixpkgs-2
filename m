From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebral-debugger: init at 3.1.0
Date: Fri, 06 Nov 2020 17:38:15 +0000
Message-ID: <103027.rc518903199@nixpkgs.nixlore.dev>
In-Reply-To: <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
References: <103027@nixpkgs.nixlore.dev> <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103027#discussion_r518903199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cerebral-debugger/default.nix b/pkgs/development/cerebral-debugger/default.nix
> @@ -0,0 +1,58 @@
> +{ stdenv
> +, fetchurl
> +, makeWrapper
> +, electron_4
> +}:
> +let
> +  electron = electron_4;

Just use electron_4 directly.

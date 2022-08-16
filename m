From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinc: init at 0.2.8
Date: Tue, 16 Aug 2022 09:19:19 +0000
Message-ID: <186909.rc946533602@nixpkgs.nixlore.dev>
In-Reply-To: <186909.rc946452580@nixpkgs.nixlore.dev>
References: <186909@nixpkgs.nixlore.dev> <186909.rc946452580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186909#discussion_r946533602
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
> @@ -0,0 +1,57 @@
> +{ lib
> +, buildGo117Module

While the package manually builds fine with Go 1.18 (and upstream recommends it), it fails on nix (I guess because go.mod declares 1.16). Tried patching it but no luck. Closing this then I guess.

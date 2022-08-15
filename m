From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sigrok: multiple updates and minor refactoring
Date: Mon, 15 Aug 2022 18:33:08 +0000
Message-ID: <186604.rc946018646@nixpkgs.nixlore.dev>
In-Reply-To: <186604.patch.bc36ea147b85@nixpkgs.nixlore.dev>
References: <186604@nixpkgs.nixlore.dev> <186604.patch.bc36ea147b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186604#discussion_r946018646
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
> @@ -1,8 +1,23 @@
> [...]
> +, libserialport
> +, librevisa
> +, doxygen
> +, glibmm
> +, python
> +, hidapi
> +, sigrok-firmware-fx2lafw
> +, version ? "0.5.2"

Consider moving version and sha to the proper location with the override removed as well. And tbh I don't understand why this was done like it was in the first place...

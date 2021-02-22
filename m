From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: run using the default jre
Date: Mon, 22 Feb 2021 01:57:49 +0000
Message-ID: <113914.rc579908632@nixpkgs.nixlore.dev>
In-Reply-To: <113914.patch.b47bb058b814@nixpkgs.nixlore.dev>
References: <113914@nixpkgs.nixlore.dev> <113914.patch.b47bb058b814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113914#discussion_r579908632
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/editors.nix b/pkgs/applications/misc/sweethome3d/editors.nix
> @@ -1,5 +1,17 @@
> [...]
> +, fetchcvs
> +, makeWrapper
> +, makeDesktopItem
> +# sweethome3d 6.4.2 does not yet build with jdk 9 and later.
> +# this is fixed on trunk (7699?) but let's build with jdk8 until then.
> +, jdk8
> +# it can run on the latest stable jre fine though
> +, jre

is jre used anywhere here or could it get removed?

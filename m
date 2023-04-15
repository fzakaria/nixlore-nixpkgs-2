From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 15 Apr 2023 09:48:23 +0000
Message-ID: <224248.rc1167466401@nixpkgs.nixlore.dev>
In-Reply-To: <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1167466401
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = {
> +    description = "A puzzle game based on hexagonal tiles";
> +    homepage = "http://hexahop.sourceforge.net";
> +    licenses = with lib.licenses; [
> +      gpl2Plus # Main code
> +      cc-by-30 # Assets
> +      lgpl2Plus # i18n
> +      lgpl3Plus # source files from Lips of Suna

Very nice, thank you!

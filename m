From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Tue, 11 Apr 2023 11:25:34 +0000
Message-ID: <224248.rc1162672059@nixpkgs.nixlore.dev>
In-Reply-To: <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1162672059
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  postFixup = ''
> +    install -Dm644 ${icon} $out/share/icons/${pname}.png
> +  '';
> +
> +  meta = {
> +    description = "A puzzle game based on hexagonal tiles";
> +    homepage = "http://hexahop.sourceforge.net";
> +    license = lib.licenses.gpl2Plus;

Where does it say that?

Also, some of the sound files have `nonfree` in their name. What's up with that? Are the assets truly under GPLv2?

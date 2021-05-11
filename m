From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xd: init at 0.4.0
Date: Tue, 11 May 2021 08:26:54 +0000
Message-ID: <122454.rc629957801@nixpkgs.nixlore.dev>
In-Reply-To: <122454.rc629512541@nixpkgs.nixlore.dev>
References: <122454@nixpkgs.nixlore.dev> <122454.rc629512541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122454#discussion_r629957801
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/xd/default.nix b/pkgs/applications/networking/p2p/xd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postInstall = ''
> +    ln -s $out/bin/XD $out/bin/XD-CLI
> +  '';
> +
> +  meta = with lib; {
> +    description = ''
> +      i2p bittorrent client
> +    '';

Fixed in 7a64336

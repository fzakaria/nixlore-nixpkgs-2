From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xd: init at 0.4.0
Date: Mon, 10 May 2021 15:08:05 +0000
Message-ID: <122454.rc629441867@nixpkgs.nixlore.dev>
In-Reply-To: <122454.patch.315d08295249@nixpkgs.nixlore.dev>
References: <122454@nixpkgs.nixlore.dev> <122454.patch.315d08295249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122454#discussion_r629441867
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/xd/default.nix b/pkgs/applications/networking/p2p/xd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = ''
> +      i2p bittorrent client
> +    '';
> +    homepage = "https://xd-torrent.github.io";
> +    maintainers = with maintainers; [ nixbitcoin ];

It seems like your forgot to add yourself to `nixpkgs/maintainers/maintainer-list.nix` so `nixbitcoin` is undefined here. See the [manual](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers) for the specifics.

Here is the full error for completeness' sake.
![image](https://user-images.githubusercontent.com/1809198/117681015-fc96c880-b1b1-11eb-8172-533c7ee2d904.png)

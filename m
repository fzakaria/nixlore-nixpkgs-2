From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] posy-cursors: init at 1.6
Date: Tue, 11 Jun 2024 21:55:25 +0000
Message-ID: <253172.rc1635521629@nixpkgs.nixlore.dev>
In-Reply-To: <253172.rc1314320393@nixpkgs.nixlore.dev>
References: <253172@nixpkgs.nixlore.dev> <253172.rc1314320393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253172#discussion_r1635521629
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/posy-cursors/default.nix b/pkgs/data/icons/posy-cursors/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    cp -r Posy_Cursor* $out/share/icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "Posy's Improved Cursors for Linux";
> +    homepage = "https://github.com/simtrami/posy-improved-cursor-linux";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ mkez ];

It is then by default `unfree`, please set it

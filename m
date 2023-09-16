From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Sat, 16 Sep 2023 08:09:58 +0000
Message-ID: <255080.rc1327924459@nixpkgs.nixlore.dev>
In-Reply-To: <255080.rc1327875438@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.rc1327875438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1327924459
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/default.nix b/pkgs/development/python-modules/manuf/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/coolbho3k/manuf";
> +    description = " Parser library for Wireshark's OUI database";
> +    platforms = platforms.linux;
> +    license = with licenses; [ lgpl3Plus asl20 ];
> +    maintainers = with maintainers; [ dsuetin ];

Done

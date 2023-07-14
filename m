From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libpinyin: 2.6.2 -> 2.8.1; ibus-libpinyin: 2.13.1 -> 2.15.3
Date: Fri, 14 Jul 2023 14:04:09 +0000
Message-ID: <243481.rc1263777205@nixpkgs.nixlore.dev>
In-Reply-To: <243481.patch.9228255e4a08@nixpkgs.nixlore.dev>
References: <243481@nixpkgs.nixlore.dev> <243481.patch.9228255e4a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243481#discussion_r1263777205
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
> @@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
>      isIbusEngine = true;
>      description = "IBus interface to the libpinyin input method";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ ericsagnes ];
> +    maintainers = with maintainers; [ linsui ericsagnes ];

I think you should add yourself in a different commit.

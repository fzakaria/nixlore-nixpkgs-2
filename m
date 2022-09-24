From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grv: remove
Date: Sat, 24 Sep 2022 02:29:10 +0000
Message-ID: <175725.rc979141749@nixpkgs.nixlore.dev>
In-Reply-To: <175725.rc979131994@nixpkgs.nixlore.dev>
References: <175725@nixpkgs.nixlore.dev> <175725.rc979131994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175725#discussion_r979141749
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -534,6 +534,7 @@ mapAliases ({
>    gr-nacl = gnuradio3_7.pkgs.nacl; # Added 2019-05-27, changed 2020-10-16
>    gr-osmosdr = gnuradio3_7.pkgs.osmosdr; # Added 2019-05-27, changed 2020-10-16
>    gr-rds = gnuradio3_7.pkgs.rds; # Added 2019-05-27, changed 2020-10-16
> +  grv = "grv has been dropped due to the lack of maintanence from upstream since 2019"; # Added 2022-06-01

Thanks! Fixed in https://github.com/NixOS/nixpkgs/pull/192682.

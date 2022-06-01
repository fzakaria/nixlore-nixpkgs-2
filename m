From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grv: remove
Date: Wed, 01 Jun 2022 11:17:53 +0000
Message-ID: <175725.rc886686218@nixpkgs.nixlore.dev>
In-Reply-To: <175725.patch.11dd9db95575@nixpkgs.nixlore.dev>
References: <175725@nixpkgs.nixlore.dev> <175725.patch.11dd9db95575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175725#discussion_r886686218
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -534,6 +534,7 @@ mapAliases ({
>    gr-nacl = gnuradio3_7.pkgs.nacl; # Added 2019-05-27, changed 2020-10-16
>    gr-osmosdr = gnuradio3_7.pkgs.osmosdr; # Added 2019-05-27, changed 2020-10-16
>    gr-rds = gnuradio3_7.pkgs.rds; # Added 2019-05-27, changed 2020-10-16
> +  grv = "grv awless has been dropped due to the lack of maintanence from upstream since 2019"; # Added 2022-06-01

```suggestion
  grv = "grv has been dropped due to the lack of maintanence from upstream since 2019"; # Added 2022-06-01
```

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio3_7: remove
Date: Sun, 16 Jan 2022 08:08:15 +0000
Message-ID: <155188.rc785404725@nixpkgs.nixlore.dev>
In-Reply-To: <155188.patch.7979f57aacef@nixpkgs.nixlore.dev>
References: <155188@nixpkgs.nixlore.dev> <155188.patch.7979f57aacef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155188#discussion_r785404725
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -346,6 +346,7 @@ mapAliases ({
>    gnuradio-limesdr = gnuradio3_7.pkgs.limesdr; # added 2019-05-27, changed 2020-10-16
>    gnuradio-rds = gnuradio3_7.pkgs.rds; # added 2019-05-27, changed 2020-10-16
>    gnuradio-osmosdr = gnuradio3_7.pkgs.osmosdr; # added 2019-05-27, changed 2020-10-16
> +  gnuradio3_7 = throw "gnuradio3_7 has been removed because it required Python 2"; # added 2022-01-16

```suggestion
  gnuradio3_7 = throw "gnuradio3_7 has been removed because it requires Python 2"; # added 2022-01-16
```

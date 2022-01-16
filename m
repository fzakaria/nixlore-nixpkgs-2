From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio3_7: remove
Date: Sun, 16 Jan 2022 08:20:38 +0000
Message-ID: <155188.rc785405889@nixpkgs.nixlore.dev>
In-Reply-To: <155188.rc785404725@nixpkgs.nixlore.dev>
References: <155188@nixpkgs.nixlore.dev> <155188.rc785404725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155188#discussion_r785405889
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -346,6 +346,7 @@ mapAliases ({
>    gnuradio-limesdr = gnuradio3_7.pkgs.limesdr; # added 2019-05-27, changed 2020-10-16
>    gnuradio-rds = gnuradio3_7.pkgs.rds; # added 2019-05-27, changed 2020-10-16
>    gnuradio-osmosdr = gnuradio3_7.pkgs.osmosdr; # added 2019-05-27, changed 2020-10-16
> +  gnuradio3_7 = throw "gnuradio3_7 has been removed because it required Python 2"; # added 2022-01-16

Actually I disagree. It could be a patch release of 3.7 is released that works with Python 2. In that case, what I wrote still applies and what you wrote no longer does ;-)
Though I should have written "was removed".

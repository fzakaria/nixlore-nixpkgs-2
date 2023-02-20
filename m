From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpulse2: init at 1.0.5
Date: Mon, 20 Feb 2023 20:29:54 +0000
Message-ID: <217223.rc1112300383@nixpkgs.nixlore.dev>
In-Reply-To: <217223@nixpkgs.nixlore.dev>
References: <217223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217223#discussion_r1112300383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -179,6 +179,7 @@ mapAliases ({
>    pysmart-smartx = pysmart; # added 2021-10-22
>    pyspotify = throw "pyspotify has been removed because Spotify stopped supporting libspotify"; # added 2022-05-29
>    pytest_6 = pytest; # added 2022-02-10
> +  pysmu = libsmu; # added 2021-09-19

We don't add aliases when the package is new.

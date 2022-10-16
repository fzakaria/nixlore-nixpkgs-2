From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrenttools: init at 0.6.2
Date: Sun, 16 Oct 2022 15:30:58 +0000
Message-ID: <196070.rc996456619@nixpkgs.nixlore.dev>
In-Reply-To: <196070.rc996456232@nixpkgs.nixlore.dev>
References: <196070@nixpkgs.nixlore.dev> <196070.rc996456232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196070#discussion_r996456619
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
> @@ -21,27 +20,29 @@ stdenv.mkDerivation rec {
>      owner = "google";
>      repo = "re2";
>      rev = version;
> -    sha256 = "sha256-UontAjOXpnPcOgoFHjf+1WSbCR7h58/U7nn4meT200Y=";
> +    hash = "sha256-UontAjOXpnPcOgoFHjf+1WSbCR7h58/U7nn4meT200Y=";
>    };
>  
> -  preConfigure = ''

Yes, it's actually done here #196123.

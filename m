From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beautifulsoup4: 4.9.3 -> 4.10.0
Date: Sun, 12 Sep 2021 07:44:50 +0000
Message-ID: <137273.rc706778912@nixpkgs.nixlore.dev>
In-Reply-To: <137273.rc706616658@nixpkgs.nixlore.dev>
References: <137273@nixpkgs.nixlore.dev> <137273.rc706616658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137273#discussion_r706778912
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
> @@ -1,20 +1,31 @@
> [...]
> +}:
>  
>  buildPythonPackage rec {
>    pname = "beautifulsoup4";
> -  version = "4.9.3";
> +  version = "4.10.0";
> +
> +  disabled = !isPy3k;

Changed, thanks.

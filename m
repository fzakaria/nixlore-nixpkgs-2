From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isso: build from master
Date: Mon, 21 Sep 2020 17:50:15 +0000
Message-ID: <97717.rc492241329@nixpkgs.nixlore.dev>
In-Reply-To: <97717.rc491702212@nixpkgs.nixlore.dev>
References: <97717@nixpkgs.nixlore.dev> <97717.rc491702212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97717#discussion_r492241329
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -1,26 +1,32 @@
> [...]
> +with python3Packages; buildPythonApplication rec {
>  
> -with python2.pkgs; buildPythonApplication rec {
>    pname = "isso";
> -  version = "0.12.2";
> +  # Can not use 0.12.2 because of:
> +  # https://github.com/posativ/isso/issues/617
> +  version = "master";

fixed

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wfuzz: 2.4.2 -> 3.1.0
Date: Sun, 03 Jan 2021 22:26:37 +0000
Message-ID: <107789.rc551062308@nixpkgs.nixlore.dev>
In-Reply-To: <107789.rc549382240@nixpkgs.nixlore.dev>
References: <107789@nixpkgs.nixlore.dev> <107789.rc549382240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107789#discussion_r551062308
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
> @@ -8,38 +9,49 @@
> [...]
> +  ] ++ lib.optionals stdenv.hostPlatform.isWindows [
> +    colorama
>    ];
>  
> -  checkInputs = [ netaddr pytest ] ++ lib.optionals isPy27 [ mock ];
> +  checkInputs = [
> +    netaddr
> +    pytest

Updated

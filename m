From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-02-27
Date: Thu, 02 Mar 2023 19:13:41 +0000
Message-ID: <218614.rc1123594276@nixpkgs.nixlore.dev>
In-Reply-To: <218614.rc1122555150@nixpkgs.nixlore.dev>
References: <218614@nixpkgs.nixlore.dev> <218614.rc1122555150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218614#discussion_r1123594276
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -50,6 +50,7 @@ mapAliases ({
>    bt_proximity = bt-proximity; # added 2021-07-02
>    BTrees = btrees; # added 2023-02-19
>    carrot = throw "carrot has been removed, as its development was discontinued in 2012"; # added 2022-01-18
> +  cchardet = faust-cchardet; # added 2023-02-14

Yes, I forgot to change the references.

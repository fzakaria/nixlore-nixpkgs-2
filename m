From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: rip out dbfile overrides
Date: Mon, 02 Oct 2023 22:20:52 +0000
Message-ID: <258575.rc1343219052@nixpkgs.nixlore.dev>
In-Reply-To: <258575.rc1343206328@nixpkgs.nixlore.dev>
References: <258575@nixpkgs.nixlore.dev> <258575.rc1343206328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258575#discussion_r1343219052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -230,9 +230,9 @@ in
>          plocate = (mkIf isPLocate (mkMerge [ common plocate ]));
>        };
>  
> -    environment.systemPackages = [ (cfg.locate.override { dbfile = cfg.output; }) ];

I've pushed the changes I like to see to #258434

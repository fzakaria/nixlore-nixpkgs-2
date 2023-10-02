From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: rip out dbfile overrides
Date: Mon, 02 Oct 2023 21:59:21 +0000
Message-ID: <258575.rc1343206328@nixpkgs.nixlore.dev>
In-Reply-To: <258575.patch.524181b5b817@nixpkgs.nixlore.dev>
References: <258575@nixpkgs.nixlore.dev> <258575.patch.524181b5b817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258575#discussion_r1343206328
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

Now the option does not really work anymore. A more complete fix is/was available at #258434 which I am now going to rebase.

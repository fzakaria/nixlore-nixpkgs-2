From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Mon, 08 Jun 2020 13:20:35 +0000
Message-ID: <89662.rc436693686@nixpkgs.nixlore.dev>
In-Reply-To: <89662.rc436359421@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev> <89662.rc436359421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#discussion_r436693686
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -45,6 +47,21 @@ in
>          '';
>        };
>  
> +      settings = mkOption {
> +        type = with types; attrsOf (oneOf [ bool str ]);
> +        default = {};
> +        description = ''
> +          ssmtp configuration. Refer to

> Makes me wish I knew this documentation format better. I'll definitely add this.

I recommend https://docbook.rocks/ 

> I feel like this isn't rendering correctly... Any thoughts?

Sorry, I wasn't clear enough. This is atm just a semantic measure that doesn't have any useful formatting unfortunately.

I still think this is useful if we ever manage to write something which properly linkifies man-pages in our manual (in fact it's somewhere on my todo list unless someone is faster :p)

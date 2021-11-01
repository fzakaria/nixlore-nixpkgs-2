From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Mon, 01 Nov 2021 13:25:13 +0000
Message-ID: <143756.rc740207647@nixpkgs.nixlore.dev>
In-Reply-To: <143756.rc739877355@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.rc739877355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r740207647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z/default.nix b/pkgs/tools/misc/z/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +            '';
> +
> +          homepage = "https://github.com/rupa/z";
> +          license = l.licenses.wtfpl;
> +          platforms = l.platforms.all;
> +          maintainers = [ l.maintainers.ursi ];
> +        };
> +    }

> with lib; is preferred over l = lib;? 

Yes.

> I thought with was generally looked down upon.

yes but that is mainly about big scopes which confusion can easily be created. meta is very straight forward and there is no chance to cause any confussion.

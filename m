From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoria: init at 5.7.15
Date: Thu, 21 Apr 2022 13:44:09 +0000
Message-ID: <169120.rc855201953@nixpkgs.nixlore.dev>
In-Reply-To: <169120.patch.24b40a255c6a@nixpkgs.nixlore.dev>
References: <169120@nixpkgs.nixlore.dev> <169120.patch.24b40a255c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169120#discussion_r855201953
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/umoria/default.nix b/pkgs/games/umoria/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      by Robert Alan Koeneke, with its first public release in 1983.
> +      The game was originally developed using VMS Pascal before being ported to the C
> +      language by James E. Wilson in 1988, and released a Umoria.
> +    '';
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.aciceri ];
> +    license = licenses.gpl3Plus;
> +  };

```suggestion
      badPlatforms = [ "aarch64-darwin" ];
  };
```

Because OfBorg did't like it. ARM64-Darwin is not building:

>  *** Configuration aarch64-apple-darwin not supported

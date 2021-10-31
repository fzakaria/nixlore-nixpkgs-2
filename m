From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Sun, 31 Oct 2021 21:57:17 +0000
Message-ID: <143756.rc739881746@nixpkgs.nixlore.dev>
In-Reply-To: <143756.rc739877355@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.rc739877355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r739881746
X-GitHub-Login: ursi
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

`with lib;` is preferred over `l = lib;`? I thought `with` was generally looked down upon.

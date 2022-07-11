From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Mon, 11 Jul 2022 05:43:56 +0000
Message-ID: <180874.rc917559375@nixpkgs.nixlore.dev>
In-Reply-To: <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r917559375
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +        SGML, XML and HTML files and filtering text streams using
> +        structural criteria.'';
> +      platforms = platforms.unix;
> +      license = licenses.gpl2Plus;
> +      maintainers = with maintainers; [ eigengrau ];
> +    };
> +  };
> +in sgrep

See first comment.

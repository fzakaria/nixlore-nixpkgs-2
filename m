From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loksh: init at 6.9
Date: Sat, 11 Sep 2021 16:08:39 +0000
Message-ID: <137319.rc706630332@nixpkgs.nixlore.dev>
In-Reply-To: <137319.rc706601867@nixpkgs.nixlore.dev>
References: <137319@nixpkgs.nixlore.dev> <137319.rc706601867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137319#discussion_r706630332
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/loksh/default.nix b/pkgs/shells/loksh/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    ncurses
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/ksh $out/bin/loksh
> +    mv $out/share/man/man1/ksh.1 $out/share/man/man1/loksh.1
> +    mv $out/share/man/man1/sh.1 $out/share/man/man1/loksh-sh.1
> +  '';

@SuperSandro2000 How do I know which order to put the attributes in generally? I was just working off the `oksh` derivation in this case.

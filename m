From: "mktip" <mktip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Wed, 19 Oct 2022 20:12:38 +0000
Message-ID: <196149.rc999892028@nixpkgs.nixlore.dev>
In-Reply-To: <196149.rc997216170@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev> <196149.rc997216170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#discussion_r999892028
X-GitHub-Login: mktip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ less ncurses ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A command line tool for browsing Hacker News in your terminal";
> +    homepage = "https://github.com/bensadeh/circumflex";
> +    license = licenses.agpl3;
> +    mainProgram = "clx";

Added myself as a maintainer and pushed the new commit. Let me know if anything else is required.

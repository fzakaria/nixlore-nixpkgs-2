From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 15:32:48 +0000
Message-ID: <196149.rc997217349@nixpkgs.nixlore.dev>
In-Reply-To: <196149.rc996895836@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev> <196149.rc996895836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#discussion_r997217349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  buildInputs = [ less ];
> +
> +  meta = with lib; {
> +    description = "a command line tool for browsing Hacker News in your terminal";
> +    homepage = "https://github.com/bensadeh/circumflex";
> +    license = licenses.agpl3;
> +    platforms = platforms.linux;

The checkboxes do nothing. ofborg automatically builds it for the 4 most common platforms.

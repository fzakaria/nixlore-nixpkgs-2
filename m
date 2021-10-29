From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove eduardosm
Date: Fri, 29 Oct 2021 12:59:14 +0000
Message-ID: <143391.rc739211694@nixpkgs.nixlore.dev>
In-Reply-To: <143391.rc738466928@nixpkgs.nixlore.dev>
References: <143391@nixpkgs.nixlore.dev> <143391.rc738466928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143391#discussion_r739211694
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -29,6 +29,6 @@ mkDerivation rec {
>      description = "Desktop client for Seafile, the Next-generation Open Source Cloud Storage";
>      license = licenses.asl20;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ eduardosm ];
> +    maintainers = with maintainers; [ ];

I'll take that (PR coming soon). @greizgh Shall I put you in as maintainer as well for the Seafile clients?

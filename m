From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Fri, 06 May 2022 12:35:28 +0000
Message-ID: <148959.rc866782827@nixpkgs.nixlore.dev>
In-Reply-To: <148959.rc764842867@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.rc764842867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r866782827
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +          cfg.plugins));
> +
> +        meta = with pkgs.lib; {
> +          homepage = "https://osticket.com/";
> +          description = "Issue tracking system";
> +          platforms = platforms.linux;
> +          maintainers = [ maintainers.wmertens ];
> +          license = licenses.gpl2;

Looks to be gpl2Only? https://github.com/osTicket/osTicket/blob/develop/LICENSE.txt

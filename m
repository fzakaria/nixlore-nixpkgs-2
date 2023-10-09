From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] varnish72: drop, varnish73: drop, varnish74: init
Date: Mon, 09 Oct 2023 11:59:23 +0000
Message-ID: <259886.rc1350210638@nixpkgs.nixlore.dev>
In-Reply-To: <259886.patch.f9f7fd208a95@nixpkgs.nixlore.dev>
References: <259886@nixpkgs.nixlore.dev> <259886.patch.f9f7fd208a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259886#discussion_r1350210638
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -853,6 +853,10 @@ mapAliases ({
>    vivaldi-widevine = throw "'vivaldi-widevine' has been renamed to/replaced by 'widevine-cdm'"; # Added 2023-02-25
>    vkBasalt = vkbasalt; # Added 2022-11-22
>    vte_290 = throw "'vte_290' has been renamed to/replaced by 'vte'"; # Added 2023-01-05
> +  varnish72 = throw "varnish 7.2 is EOL. Either use the LTS or upgrade."; # Added 2023-10-09
> +  varnish73 = throw "varnish 7.3 is EOL. Either use the LTS or upgrade."; # Added 2023-10-09

`varnish74` isn't in nixpkgs yet, so you currently can't upgrade.

I can add it. Would you prefer me to just push that to this branch, open a PR against your branch, open a new PR against nixpkgs, … ?

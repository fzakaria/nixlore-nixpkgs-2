From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] varnish72: drop, varnish73: drop, varnish74: init
Date: Mon, 09 Oct 2023 12:04:12 +0000
Message-ID: <259886.c1752882237@nixpkgs.nixlore.dev>
In-Reply-To: <259886@nixpkgs.nixlore.dev>
References: <259886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259886#issuecomment-1752882237
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please be free to push on that PR

Le lun. 9 oct. 2023 à 14:00, ajs124 ***@***.***> a écrit :

> ***@***.**** requested changes on this pull request.
> ------------------------------
>
> In pkgs/servers/varnish/default.nix
> <https://github.com/NixOS/nixpkgs/pull/259886#discussion_r1350209718>:
>
> >    varnish60 = common {
>      version = "6.0.11";
>      hash = "sha256-UVkA2+tH/9MOs5BlyuAzFnmD7Pm9A6lDWic2B+HRKNs=";
>    };
> -  # EOL 2023-09-15
> -  varnish72 = common {
> -    version = "7.2.1";
> -    hash = "sha256-TZN9FyCo7BnFM/ly2TA6HJiJt7/KdDeJOuXCfPIEqUA=";
> -  };
> -  # EOL 2024-03-15
>
> This date still matches what's on endoflife.date and hasn't passed yet.
> However, it will during the maintenance window for 23.11, if that's what
> you mean.
>
> 7.4 is out, but I seem to have missed that.
> ------------------------------
>
> In pkgs/top-level/aliases.nix
> <https://github.com/NixOS/nixpkgs/pull/259886#discussion_r1350210638>:
>
> > @@ -853,6 +853,10 @@ mapAliases ({
>    vivaldi-widevine = throw "'vivaldi-widevine' has been renamed to/replaced by 'widevine-cdm'"; # Added 2023-02-25
>    vkBasalt = vkbasalt; # Added 2022-11-22
>    vte_290 = throw "'vte_290' has been renamed to/replaced by 'vte'"; # Added 2023-01-05
> +  varnish72 = throw "varnish 7.2 is EOL. Either use the LTS or upgrade."; # Added 2023-10-09
> +  varnish73 = throw "varnish 7.3 is EOL. Either use the LTS or upgrade."; # Added 2023-10-09
>
> varnish74 isn't in nixpkgs yet, so you currently can't upgrade.
>
> I can add it. Would you prefer me to just push that to this branch, open a
> PR against your branch, open a new PR against nixpkgs, … ?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/259886#pullrequestreview-1664290674>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRGC74WQCSSMTOJSUYTX6PRMFAVCNFSM6AAAAAA5YCHFWSVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTMNRUGI4TANRXGQ>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

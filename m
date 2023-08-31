From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: add licensing information for plugins
Date: Thu, 31 Aug 2023 19:09:28 +0000
Message-ID: <238407.c1701612040@nixpkgs.nixlore.dev>
In-Reply-To: <238407@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407#issuecomment-1701612040
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should definitely document it in the release notes, it's not obvious
because it's kind of private API for nixpkgs usage and there's no real API
stability on those.

Either case, let's document it, yes.

Le jeu. 31 août 2023 à 21:59, Frédéric Tobias Christ <
***@***.***> a écrit :

> This change breaks my configuration.
> As described in the wiki <https://nixos.wiki/wiki/Nextcloud#Apps> I add
> apps to nextcloud, via extraApps:
>
> eg.:
>
>     extraApps = {
>       spreed = pkgs.fetchNextcloudApp rec {
>         url = "https://github.com/nextcloud-releases/spreed/releases/download/v17.0.2/spreed-v17.0.2.tar.gz";
>         sha256 = "sha256-TJuQYQQGjXcf4YIsP0mIOlJA8DB8z698FfWU9Os2bh0=";
>       };
>
> Due to breaking changes, I now need to also provide license as an
> argument for `fetchNextcloudApp.
> Shouldn't breaking changes be documented somewhere?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/238407#issuecomment-1701597340>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRA5LTFSQK3NHAR73Y3XYDNKTANCNFSM6AAAAAAZK3IMBI>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: suggest using `--runtime` on `systemctl edit`
Date: Thu, 14 Sep 2023 15:58:40 +0000
Message-ID: <252766.c1719728142@nixpkgs.nixlore.dev>
In-Reply-To: <252766@nixpkgs.nixlore.dev>
References: <252766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252766#issuecomment-1719728142
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct :)

Le jeu. 14 sept. 2023 à 14:15, Aaron Andersen ***@***.***> a
écrit :

> No but they said they were OK with it, we should def. send a copy
> upstream, if Max is too busy I can send it with its author information
> today :)
>
> i think the idea is to rewrite the patch so that it isn't nixos
> specific... place a check if /etc/systemd/system is read-only and then
> present a similar message that doesn't mention nixos by name - other
> distros could have an immutable /etc and benefit from this change as well
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/252766#issuecomment-1719336081>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRFQOEQJW7FXGXAHJILX2LYOHANCNFSM6AAAAAA4HO7O64>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>

From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot 4 RC 1 Isn't Openning At All
Date: Thu, 23 Feb 2023 15:45:24 +0000
Message-ID: <216940.c1442009064@nixpkgs.nixlore.dev>
In-Reply-To: <216940@nixpkgs.nixlore.dev>
References: <216940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216940#issuecomment-1442009064
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, I guess that's why it's still broken when I'm using master on my flake
lol

On Thu, 23 Feb 2023, 21:51 jansol, ***@***.***> wrote:

> Not in master yet, only in staging(-next) since a ton of packages depend
> on that one and have to be rebuilt. Staging-next gets merged into master
> once it passes enough tests, see #216499
> <https://github.com/NixOS/nixpkgs/pull/216499> . From master things then
> get merged into the release channels after passing the release channgels'
> respective tests.
>
> 22.11 seems to have an older libX11 so it should not be affected by this
> issue. No idea if it will get bumped.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/216940#issuecomment-1441923917>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AFIOKCXTJW5STTJZCKSU7R3WY52QXANCNFSM6AAAAAAVAJMYHI>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

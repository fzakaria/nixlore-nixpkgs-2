From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: 3.11.6 -> 4.0.1
Date: Fri, 01 Jul 2022 05:38:51 +0000
Message-ID: <177052.c1171956260@nixpkgs.nixlore.dev>
In-Reply-To: <177052@nixpkgs.nixlore.dev>
References: <177052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177052#issuecomment-1171956260
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow... We had to remove it due to the fact that it's not supported for the
next stables lifecycle.

We also rather remove it early after previous branchoff rather than late
just before branchoff to not risk breaking things like this just before the
release is created.

https://www.php.net/supported-versions.php

On Fri, Jul 1, 2022, 03:56 freezeboy ***@***.***> wrote:

> After some more checks, in fact Moodle requires php7.4 atm they don't
> support PHP 8
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/177052#issuecomment-1171841042>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADQZEUZHUDV4DWSQIOQ2Q3VRZF5PANCNFSM5YKRTKJA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>

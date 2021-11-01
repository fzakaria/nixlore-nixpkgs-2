From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add systemd-userdbd.service
Date: Mon, 01 Nov 2021 09:41:43 +0000
Message-ID: <143988.c956080305@nixpkgs.nixlore.dev>
In-Reply-To: <143988@nixpkgs.nixlore.dev>
References: <143988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143988#issuecomment-956080305
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.  The socket gets pulled in by sockets.target only.

It will be started as soon as somebody wants to query the API.

On Mon, 1 Nov 2021, 10:33 Florian Klink, ***@***.***> wrote:

> Also needs release notes. Does this service get pulled in on boot?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/143988#issuecomment-956075451>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIZVE3C2SJ2NG6BOAI3UJZNGVANCNFSM5HCHOXAA>
> .
>

From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs podman and qemu on darwin don't play well together
Date: Tue, 10 May 2022 13:41:55 +0000
Message-ID: <169118.c1122413497@nixpkgs.nixlore.dev>
In-Reply-To: <169118@nixpkgs.nixlore.dev>
References: <169118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169118#issuecomment-1122413497
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a manual workaround yes. But it sort of defeats the purpose of the
using nix if you have to do this and you'll have to update the path if you
ever upgrade qemu so it's only a temporary fix.

On Tue, May 10, 2022 at 9:11 AM Ivan Kovnatsky ***@***.***>
wrote:

> I just corrected the path for: edk2-aarch64-core.fd, nothing else.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/169118#issuecomment-1122370141>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAJ5N2RB22VHLWO6OLOLNTVJJOATANCNFSM5TUPLN6Q>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

--
Jeremy Wall
http://jeremy.marzhillstudios.com
***@***.***

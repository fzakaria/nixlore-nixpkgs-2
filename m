From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutdown hangs for ~ 90s waiting for s6-svscan
Date: Tue, 11 Oct 2022 08:18:12 +0000
Message-ID: <182916.c1274286710@nixpkgs.nixlore.dev>
In-Reply-To: <182916@nixpkgs.nixlore.dev>
References: <182916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182916#issuecomment-1274286710
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea where s6 is coming from.  I don't reference it in any of my
configs.  I assume it's some recent dependency-of-a-dependency of some
nixos base thing.

It looks like the hang happens after all the containers are shut down, but
I'm not sure.

On Sun, Jul 31, 2022 at 9:58 AM Alyssa Ross ***@***.***>
wrote:

> Do you know where s6 is coming from? Do you use it on your NixOS system,
> or in one of your containers? I don't see any upstream NixOS modules that
> use s6.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/182916#issuecomment-1200461768>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAI26JNZ44MQ3NSYIT37Y43VW2WEXANCNFSM54UNZA5Q>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

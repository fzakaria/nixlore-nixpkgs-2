From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2022.5 -> 2023.1
Date: Fri, 24 Mar 2023 22:04:27 +0000
Message-ID: <218231.c1483481774@nixpkgs.nixlore.dev>
In-Reply-To: <218231@nixpkgs.nixlore.dev>
References: <218231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218231#issuecomment-1483481774
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, and that makes sense. It didn’t break for me because I don’t
use both packages. I override the version used in the nixos module to the
GUI version. I can see how a user might use the default in the module and
install the gui separately though, which I assume is how they end up using
both.

The GUI build should now be able to support ARM, which is why we originally
used non-gui for the module. Might be worth revisiting that default.

On Fri, Mar 24, 2023 at 11:08 AM Cole Helbling ***@***.***>
wrote:

> (This was not ryantm's fault, his bot just automates small upgrades like
> this.)
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/218231#issuecomment-1483408689>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABHHBTHJIG4KVAZKIV7RUDW5YEN5ANCNFSM6AAAAAAVH2L3TQ>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>

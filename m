From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Provide an update script.
Date: Tue, 11 Oct 2022 08:34:38 +0000
Message-ID: <180827.c1274311178@nixpkgs.nixlore.dev>
In-Reply-To: <180827@nixpkgs.nixlore.dev>
References: <180827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180827#issuecomment-1274311178
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping them in their respective files and patch these instead?

On Sat, Jul 9, 2022, 18:03 Pol Dellaiera ***@***.***> wrote:

> Another note is that I'm against keeping the version and the hash in that
> single JSON file since I like having the version and hash declared in the
> same place as the rest of the extensions and such.
>
> On Sat, Jul 9, 2022, 16:55 ajs124 *@*.***> wrote:
>
> The usage of nix hash to-sri is a flakes command and doesn't work on
> stable nix.
>
> Is there a stable nix command that can do this? If not, our best bet is
> probably just adding --experimental-features nix-command.
>
> —
> Reply to this email directly, view it on GitHub
> #180827 (comment)
> <https://github.com/NixOS/nixpkgs/pull/180827#issuecomment-1179557412>,
> or unsubscribe
>
> https://github.com/notifications/unsubscribe-auth/AADQZEQMRERPVUZRMUCPEBDVTGHFFANCNFSM53DB7PUQ
> .
> You are receiving this because your review was requested.Message ID:
> *@*.***>
>
> What do you have in mind then ? How would you see the thing ideally ?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/180827#issuecomment-1179566755>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADQZEXBYFR7A4ONJVMWWM3VTGPGTANCNFSM53DB7PUQ>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>

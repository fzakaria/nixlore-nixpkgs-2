From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Thu, 18 Feb 2021 19:27:42 +0000
Message-ID: <112891.c781581482@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-781581482
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but the systemd module should support starting the systemd binary for a
set of environment variables.  That's something we'd have to add to allow
the dysonmia module to use this.

On Thu, 18 Feb 2021, 20:19 Florian Klink, <notifications@github.com> wrote:

> @arianvp <https://github.com/arianvp> Nice pointer! I'd propose setting
> this in the dysonmia NixOS module though, not unconditionally ;-)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-781576806>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI6DAVSV5LOJICI3TR3S7VR4LANCNFSM4XQSRSMQ>
> .
>

From: "jduan" <jduan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install shellcheck on mac (apple silicon)
Date: Mon, 13 Sep 2021 15:38:45 +0000
Message-ID: <137159.c918319193@nixpkgs.nixlore.dev>
In-Reply-To: <137159@nixpkgs.nixlore.dev>
References: <137159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137159#issuecomment-918319193
X-GitHub-Login: jduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did `nix-channel --update` and was able to install shellcheck. I
thought I updated my channels recently but I guess I hadn't done it for a
while. Thanks again for your help!

I'm happy I can install shellcheck now via nix instead of homebrew.

On Mon, Sep 13, 2021 at 2:12 AM Domen Kožar ***@***.***>
wrote:

> Your channel is too old:
>
> $ git show -p 6cc260cfd60
> commit 6cc260cfd60f094500b79e279069b499806bf6d8 (HEAD, origin/nixpkgs-unstable)
> Author: Jan Tojnar ***@***.***>
> Date:   Wed Sep 1 14:51:06 2021 +0200
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/137159#issuecomment-917995292>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADOOYQEGT77E3MZTIDCXODUBW6BFANCNFSM5DWIUSSA>
> .
>

--
Cheers,
Jingjing Duan

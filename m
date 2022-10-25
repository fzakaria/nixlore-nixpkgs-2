From: "wykurz" <wykurz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not override libs previously installed via nix-env
Date: Tue, 25 Oct 2022 23:12:09 +0000
Message-ID: <197129.c1291234717@nixpkgs.nixlore.dev>
In-Reply-To: <197129@nixpkgs.nixlore.dev>
References: <197129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197129#issuecomment-1291234717
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using --pure is not a usable workaround for this issue. Most times you want
to have a shell with an editor etc and just bring in some project related
dependencies.

On Tue, Oct 25, 2022, 3:48 PM Dmitry Kalinkin ***@***.***>
wrote:

> Have you tried --pure?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/197129#issuecomment-1291179771>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWBCN2QQKJ6WY77H7JHU3WFBITXANCNFSM6AAAAAARLRWZAU>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nhentai: init -> 0.4.16
Date: Sat, 28 Aug 2021 05:23:52 +0000
Message-ID: <135489.c907572933@nixpkgs.nixlore.dev>
In-Reply-To: <135489@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489#issuecomment-907572933
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i do still want this packaged just trying to learn how to rebase, i haven't quite got the hang of it, also i will probably end up making a new pr things have gotten a little broken
> […](#)
> On Fri, Aug 27, 2021 at 9:35 AM Moritz Hedtke ***@***.***> wrote: Also maybe use a separate branch then as it's not recommended to create pull requests from the main branch. — You are receiving this because you authored the thread. Reply to this email directly, view it on GitHub <[#135489 (comment)](https://github.com/NixOS/nixpkgs/pull/135489#issuecomment-907249809)>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AMM2DGTRFIHYWOXUKYIIHYDT66PCBANCNFSM5CVWHLUQ> .

Here's some help:

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the fix-up commits.

 `git rebase -i` is a powerful command which achieves this, I created a small video demonstrating it's use [here](https://www.youtube.com/watch?v=OR8Q-4PLalc). A more indepth text tutorial can be found [here](https://www.atlassian.com/git/tutorials/rewriting-history/git-rebase)

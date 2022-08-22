From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS patch 'nss-3.15.4-pem-support-20140109.patch.xz' URL is a 404
Date: Mon, 22 Aug 2022 23:13:59 +0000
Message-ID: <187314.c1223304803@nixpkgs.nixlore.dev>
In-Reply-To: <187314@nixpkgs.nixlore.dev>
References: <187314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187314#issuecomment-1223304803
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a CICD setup with our own private cache... so I guess I have to add
something to it.

I know nix store can do that but I don't have the signing keys...
I am trying to just cherry-pick that change for now and do the rebuild.

Farid Zakaria

On Mon, Aug 22, 2022 at 3:58 PM Sandro ***@***.***> wrote:

> You should be able to to download the file from web.archive.org and add
> it with nix store add-file.
>
> wget https://web.archive.org/web/20210305023555/http://dev.gentoo.org/~polynomial-c/mozilla/nss-3.15.4-pem-support-20140109.patch.xz
> nix store add-file nss-3.15.4-pem-support-20140109.patch.xz
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/187314#issuecomment-1223292515>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAETXDQH6HKVCGYORG54463V2QA2HANCNFSM56535FTA>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>

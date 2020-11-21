From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: add missing deps for S3
Date: Sat, 21 Nov 2020 22:29:04 +0000
Message-ID: <104089.c731646261@nixpkgs.nixlore.dev>
In-Reply-To: <104089@nixpkgs.nixlore.dev>
References: <104089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104089#issuecomment-731646261
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two backends. s3:// URLs use the older boto2 backend and
boto3+s3:// URLs use the newer boto3 backend.

On Sat, Nov 21, 2020 at 11:24 AM Vika <notifications@github.com> wrote:

> There's boto and boto3 in this list, which sounds suspicious.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/104089#issuecomment-731624764>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAPATLAE7LOCPVOACLJA6LSRAHYXANCNFSM4TZCHSBA>
> .
>

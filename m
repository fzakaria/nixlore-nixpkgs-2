From: "mfarrugi" <mfarrugi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Mon, 28 Sep 2020 16:00:30 +0000
Message-ID: <98611.c700127367@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-700127367
X-GitHub-Login: mfarrugi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the same sort of problem. In your case none of the .bazelrc
flags apply to query which might be the source of the problem.

On Mon, Sep 28, 2020 at 8:00 AM Silvan Mosberger <notifications@github.com>
wrote:

> Could this be related to tweag/rules_haskell#1414
> <https://github.com/tweag/rules_haskell/issues/1414>? In my quick
> testing, this PR's bazel didn't fix that issue, so maybe not.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-699962554>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAROG6BSWPK2U3QHL4XTGYDSIB3F3ANCNFSM4RXYWHGQ>
> .
>

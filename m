From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: wrap setuptools in hook for catching conflicts
Date: Thu, 11 Aug 2022 08:01:40 +0000
Message-ID: <185815.c1211668986@nixpkgs.nixlore.dev>
In-Reply-To: <185815@nixpkgs.nixlore.dev>
References: <185815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185815#issuecomment-1211668986
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will fix the cases where the build system is not setuptools. If the
build system is setuptools it will still be missed. We could maybe
introduce a HOST_PYTHONPATH here like mkDerivation does with.

On Wed, 10 Aug 2022, 21:44 Stefan Frijters, ***@***.***>
wrote:

> Does this also fix the pythonImportsCheck issue reported in #133032
> <https://github.com/NixOS/nixpkgs/issues/133032> ?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/185815#issuecomment-1211189329>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ33YN32Z5DVSLKKORJDVYQBALANCNFSM56BPFIXA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

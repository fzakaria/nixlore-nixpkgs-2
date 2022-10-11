From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: stdenv.mkDerivation: topologically sorted phases
Date: Tue, 11 Oct 2022 09:18:52 +0000
Message-ID: <189714.c1274383790@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714#issuecomment-1274383790
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we could explcitly add the pre/post for the default phases. But
then we need to remove runHook in existing code. Or somehow detect that it
already ran?

On Wed, 7 Sept 2022, 17:30 Robert Hensing, ***@***.***> wrote:

> This functionality overlaps with runHook. Could this be integrated?
>
> Maybe improve and generalize them before integrating them?
>
>    - #175605 <https://github.com/NixOS/nixpkgs/issues/175605>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/189714#issuecomment-1239544080>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ3YJVMTFFUBDMUZ2QTTV5CYIRANCNFSM6AAAAAAQEJN6IA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

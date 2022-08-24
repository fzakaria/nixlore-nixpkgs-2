From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/gnupg: Use `--disable-ccid` if pcscd is enabled.
Date: Wed, 24 Aug 2022 07:24:47 +0000
Message-ID: <184493.c1225304915@nixpkgs.nixlore.dev>
In-Reply-To: <184493@nixpkgs.nixlore.dev>
References: <184493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184493#issuecomment-1225304915
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. Just cherry pick the commit and try. Let us know your results.

genofire ***@***.***> schrieb am Mi., 24. Aug. 2022, 04:02:

> hmm, would that fix my yubi-key access? after a few days, i got problem
> with gnupg, that i could not enter pin / does not find correct.
>
> current i start an old nixos-rebuild, and it works fine again:
> with warning of newer home-manager gpg-agent:
> gpg: WARNING: server 'gpg-agent' is older than us (2.3.6 < 2.3.7)
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/184493#issuecomment-1225085026>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAPEKTN2GOAO5NOMTFIO3NLV2V7DPANCNFSM55GSFROQ>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

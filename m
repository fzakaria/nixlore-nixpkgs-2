From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: update script fixed
Date: Sun, 27 Feb 2022 14:40:35 +0000
Message-ID: <161906.c1053575742@nixpkgs.nixlore.dev>
In-Reply-To: <161906@nixpkgs.nixlore.dev>
References: <161906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161906#issuecomment-1053575742
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This overall looks good to me!

:)

> We could split out the `k3sServer` derivation into its own file if we wanted, which could allow using `nix-prefetch` for it too.
> 
> The whole `setKV` dance still seems a bit hacky compared to, say, generating a standalone file we could import with all the bits that change... but I guess there's maybe some other tradeoffs there too.

A standalone file would be useful for offering parallel versions of K3s as well. Which I have missed myself when trying to temporarily avoid a latest Kubernetes change.

Can we merge this as it is and later we put more thought into this?

From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vault-bin: wrap with gawk glibc
Date: Tue, 29 Jun 2021 16:53:30 +0000
Message-ID: <128516.c870760109@nixpkgs.nixlore.dev>
In-Reply-To: <128516@nixpkgs.nixlore.dev>
References: <128516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128516#issuecomment-870760109
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The fact that `vault` relies on `getent` is not new (see [this](https://github.com/serokell/vault-secrets/blob/master/modules/vault-secrets.nix#L201) for example). Did something change, or is this just a general desire for streamlining?
> 
> general desire to encapsulate it's dependencies, and not have to rely on any assumptions.

Fair. If you look around in the repo I linked above, we have some VM tests you could look at, which might help with the failing tests here.

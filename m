From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.6 -> 24.1.1
Date: Sat, 02 Oct 2021 14:23:09 +0000
Message-ID: <140256.c932760639@nixpkgs.nixlore.dev>
In-Reply-To: <140256@nixpkgs.nixlore.dev>
References: <140256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140256#issuecomment-932760639
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure for plausible is unrelated 
```
ERTS found in /nix/store/lb2bx48ipzvka2vwphxk2xf32bmrpjmb-plausible-1.3.0 - removing references to erlang
consumeEntire(): ERROR: Input null bytes, won't process
```
substituteInPlace is being run on a binary.
I'll have a look and make a follow up PR for it.

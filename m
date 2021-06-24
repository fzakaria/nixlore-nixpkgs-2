From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 19:14:59 +0000
Message-ID: <127863.c867888687@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867888687
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not following you here. Are you saying that in every invocation of it, the cross toolchains would be rebuilt from scratch?
> 
> As far as I remember, Nix caches the built artifacts at `/nix/store`. It would happen once and never more (except maybe in subsequent GCC updates).

Of course, it caches the output. But the last time I tried to use `shell.nix` on my laptop, it took days to build gcc :rofl:

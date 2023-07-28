From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitscope tools don't seem to work
Date: Fri, 28 Jul 2023 13:48:53 +0000
Message-ID: <245730.c1655717896@nixpkgs.nixlore.dev>
In-Reply-To: <245730@nixpkgs.nixlore.dev>
References: <245730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245730#issuecomment-1655717896
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for jumping on this @bjornfor 🙏🏿 

@pbek I've cooked these up in what feels like forever ago, haven't actively fiddled with the scopes in a bit to notice and must admit I don't understand `buildFHS*` well enough, so I'm happy to learn from @bjornfor here.

Not an answer but I've always build stuff somewhere in my home directory `~`, perhaps that approach kind of allows you to get by this issue for now (provided, I understood the issue correctly).

TL;DR: Even my nixos-config resides somewhere in `~/src`. In my non-Flake days I would provide the args `-I nixos="$(MY_NIXPKGS_PATH)/nixos" -I nixpkgs="$(MY_NIXPKGS_PATH)"` to `nixos-rebuild switch` in order to not have to cd. With flakes, I haven't had to think about this at all.

Hope you're set up to probe boards soon-ish.

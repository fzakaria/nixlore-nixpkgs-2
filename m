From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Sun, 31 Jan 2021 18:36:54 +0000
Message-ID: <109479.c770428377@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-770428377
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vbgl Which hash do you want me to change to? The one in the PR is the one `nix-prefetch-url --unpack` returns. Isn't that as it should be?

This is the correct hash:
```bash
$ nix-prefetch-url --unpack https://github.com/coq/coq/archive/V8.13.0.zip
unpacking...
[8.5 MiB DL]
path is '/nix/store/a7h7ym385f3kw62csx2rmy8zghbgmp4b-V8.13.0.zip'
1l2c63vskp8kiyxiyi5rpgbmnv67ysn3y4lybd6nj0li5llibifi
```

> My understanding of the comments above is that there's an issue on darwin, which I can't test or do anything about.

The issue on darwin is that `nix-preferch-url` does not work for some zip files... but here the hash is wrong anyway (and I launched GrahamcOfBorg to witness it [here](https://github.com/NixOS/nixpkgs/pull/109479/checks?check_run_id=1802077183).)

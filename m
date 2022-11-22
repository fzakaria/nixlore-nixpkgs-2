From: "notmysegv" <notmysegv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Tue, 22 Nov 2022 07:28:13 +0000
Message-ID: <201798.c1323225550@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1323225550
X-GitHub-Login: notmysegv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did some personal testing here's everything that I've tested that works:
>
>     * Initialising a repository (`sl init <path>`)
>
>     * Cloning from Git (`sl clone --git <url>`)
>
>     * Smart log (`sl sl`)
>
>     * Interactive smart log (`sl web`)
>
>       * This one needed `nodejs` in PATH so I temporarily installed it using `nix profile install nixpkgs#nodejs`
>
>     * Pulling and pushing (`sl pull`/`sl push`)
>
>
> Safe to say, I believe this works :stuck_out_tongue:

Following up with this, the latest commit also works as expected, with one notable exception being **`sl web`/`sl isl`** which returns the following error:
```
abort: No such file or directory: /nix/store/kjlzi41rbd36gq78h0balmwqk8fmd0gj-python3.10-sapling-0.1.20221118-210929-cfbb68aa/lib/python3.10/site-packages/edenscm/commands/../../edenscm-isl/run-isl
```
Everything else works as expected!

P.S.: Great job on the package! Excited to see these final kinks worked out and Sapling officially available in Nixpkgs :)

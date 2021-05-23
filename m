From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scrapy: disable flaky test
Date: Sun, 23 May 2021 13:47:01 +0000
Message-ID: <124153.c846565922@nixpkgs.nixlore.dev>
In-Reply-To: <124153@nixpkgs.nixlore.dev>
References: <124153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124153#issuecomment-846565922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124153` at 486902ac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python38Packages.scrapy <https://gist.github.com/e60e1fd419782042fc8dd1f5c85f50f3>
- python38Packages.scrapy-deltafetch <https://gist.github.com/6681c9d78440a3ca57bea402afe6ef3a>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/6e90491f6107d528b5603e1f4503895b>
- python38Packages.scrapy-splash <https://gist.github.com/836d511a67b3068e436accb11745fb34>
- python39Packages.scrapy <https://gist.github.com/ece3b39eb7ec67a980cc983d0217176d>
- python39Packages.scrapy-deltafetch <https://gist.github.com/98ca5d61f6b2797218089f814940e9c0>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/befd16b0f61aabfa52903bfd05df9584>
- python39Packages.scrapy-splash <https://gist.github.com/a7b2f174aee903e77620e7eca1572d1b>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124153` at 486902ac run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python38Packages.scrapy <https://gist.github.com/47828c6d9ad577fcbf099b072d976baa>
- python38Packages.scrapy-deltafetch <https://gist.github.com/d7b24e0b4697f6a1723193b5c5129d82>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/be13f5a5339d4129a9ae02339e2784fb>
- python38Packages.scrapy-splash <https://gist.github.com/c3e28f5ec1995c34416d4d765f1f06ae>
- python39Packages.scrapy <https://gist.github.com/9497d983dd924fa24db0e95e06464f79>
- python39Packages.scrapy-deltafetch <https://gist.github.com/88c5f0052943e07b9e4977e95474cdcb>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/7e1a984ce0a3ffb21967b627de004e16>
- python39Packages.scrapy-splash <https://gist.github.com/6627c6bcea072327bec349d7337e5f21>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

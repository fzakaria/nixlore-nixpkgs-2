From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.w3lib: Fix build failure with Python 3.8.8
Date: Mon, 01 Mar 2021 20:27:04 +0000
Message-ID: <114778.c788249396@nixpkgs.nixlore.dev>
In-Reply-To: <114778@nixpkgs.nixlore.dev>
References: <114778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114778#issuecomment-788249396
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114778` at 6c0e69f8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- python37Packages.itemloaders <https://gist.github.com/46a09b7eda1fb94fcbbcef5c2267a996>
- python37Packages.parsel <https://gist.github.com/f8b428711f9b502924d4c97aad92110f>
- python37Packages.scrapy <https://gist.github.com/06bb74da94f4d4e9fdb8daa0499750ea>
- python37Packages.scrapy-deltafetch <https://gist.github.com/9f98d2b0a50f04cdb29b6a7a0a8588de>
- python37Packages.scrapy-fake-useragent <https://gist.github.com/505a311126e7c6e5f958c060fb47a9cb>
- python37Packages.scrapy-splash <https://gist.github.com/d24b60b85d7168ae5063a87df8dd0fa9>
- python37Packages.w3lib <https://gist.github.com/195388b14a02653c108af266af8f0570>
- python38Packages.itemloaders <https://gist.github.com/737cef934a3403f91d33813230bfa3d8>
- python38Packages.parsel <https://gist.github.com/e55c8a68d7747c57f705dab33bd71bb8>
- python38Packages.scrapy <https://gist.github.com/005ae442bcead2d59ec5e963d201a65b>
- python38Packages.scrapy-deltafetch <https://gist.github.com/8e2caaeb17484f23265de77faf3956fc>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/72b55bed9962118e15a34d1d4e812c87>
- python38Packages.scrapy-splash <https://gist.github.com/e165e24807d8d3246734be227f07ce08>
- python38Packages.w3lib <https://gist.github.com/fa8fb8b853d82ff6ea6b66a021243f7e>
- python39Packages.itemloaders <https://gist.github.com/1d9d473d044e4d758882cd4c87cf2c5d>
- python39Packages.parsel <https://gist.github.com/c8032c85f65fdb4a40a9b5ea04776f42>
- python39Packages.scrapy <https://gist.github.com/03d6cc1bfba8db9ed43acacfa4f843dc>
- python39Packages.scrapy-deltafetch <https://gist.github.com/0204bb52f875d7d11d65c6160ac33852>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/4a034263e5c1ea2bdaf650ddca09256e>
- python39Packages.scrapy-splash <https://gist.github.com/1ec7bf39b46073916f13c527969d25db>
- python39Packages.w3lib <https://gist.github.com/04b79107b6ddd6a971caa6abb3c6faf0>

--------

Result of `nixpkgs-review pr 114778` at 6c0e69f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- python37Packages.itemloaders <https://gist.github.com/081c71c6f09b14838fcfc4741da07ac3>
- python37Packages.parsel <https://gist.github.com/a2fa9962abe4e828aef90ac344c970ae>
- python37Packages.scrapy <https://gist.github.com/56c6e9b9b0bc4a02d422ec455846ced2>
- python37Packages.scrapy-deltafetch <https://gist.github.com/0e0b4f986f15a655bd39bd3527d88386>
- python37Packages.scrapy-fake-useragent <https://gist.github.com/4ffa00a6f98110ba1bdf7f552ba470f4>
- python37Packages.scrapy-splash <https://gist.github.com/1ee2d1be472d8f216cca2177213e7470>
- python37Packages.w3lib <https://gist.github.com/2f65798a764d8e6d4c5084e35cb4323a>
- python38Packages.itemloaders <https://gist.github.com/2ff90f87e4007345721ea9fa40a6ee11>
- python38Packages.parsel <https://gist.github.com/4cd7b66a6c3b25ca09e245b5e72ddbfb>
- python38Packages.scrapy <https://gist.github.com/82a81ac500ad1dfdf20e86a6cd25b607>
- python38Packages.scrapy-deltafetch <https://gist.github.com/fd3380507e9dada0d649164124adb8dd>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/5f5bda3a03ef05d0084f8aab026da485>
- python38Packages.scrapy-splash <https://gist.github.com/822377e050fbcb904bc0cd698cbd0135>
- python38Packages.w3lib <https://gist.github.com/5f7e9a836054922591f1cbae76563fc4>
- python39Packages.itemloaders <https://gist.github.com/a4887166c5cd89f7db8f7c19cac32ee3>
- python39Packages.parsel <https://gist.github.com/0a18dc2f171972c372d8fdc0261bd49a>
- python39Packages.scrapy <https://gist.github.com/9cb03d2cfb65fda32c8e82474285d905>
- python39Packages.scrapy-deltafetch <https://gist.github.com/f7ff9ea2a51d515462d076c5cda790a6>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/fd8b7ac24fab4dbb66cfe1cd441b7c03>
- python39Packages.scrapy-splash <https://gist.github.com/269a7b0f5fffa39dbce611dc58eee0d5>
- python39Packages.w3lib <https://gist.github.com/ba902ab2c0cdb4ce10ea58c8565aee85>

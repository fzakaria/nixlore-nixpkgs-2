From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microserver: init at 0.1.8
Date: Sat, 12 Sep 2020 02:55:35 +0000
Message-ID: <97748.c691390763@nixpkgs.nixlore.dev>
In-Reply-To: <97748@nixpkgs.nixlore.dev>
References: <97748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97748#issuecomment-691390763
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not build for me:

````
hash mismatch in fixed-output derivation '/nix/store/vf6s0vfzybsdh5z5k82xsxdlcr11mg7w-microserver-0.1.8-vendor.tar.gz':
  wanted: sha256:0ldn7g154ncg0h10442p1kr4nmx63wbws74ywm6z64g8kvciv54m
  got:    sha256:1yn3xmmhpixiviayicl2szlzfjx5crffp3pq75d5nz6ky3miai9l
cannot build derivation '/nix/store/ca5z4birnh5jdjhl3hzc53qsrwzzhcmm-microserver-0.1.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ca5z4birnh5jdjhl3hzc53qsrwzzhcmm-microserver-0.1.8.drv' failed
````

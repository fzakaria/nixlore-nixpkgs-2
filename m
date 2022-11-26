From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: httping fails to build
Date: Sat, 26 Nov 2022 10:06:33 +0000
Message-ID: <202946.c1328018333@nixpkgs.nixlore.dev>
In-Reply-To: <202946@nixpkgs.nixlore.dev>
References: <202946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202946#issuecomment-1328018333
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `error: 1 dependencies of derivation '/nix/store/cphasgk20rb6284d9sd80vh92cx0si2h-darwin-system-23.05.20221125.32802ab+darwin4.6349b99.drv' failed to build`

I guess you are on darwin? I think it is failing on hydra then, log: https://hydra.nixos.org/build/199361431/nixlog/2

Edit: Oh it's useconds_t, so it's https://github.com/folkertvanheusden/HTTPing/issues/4?

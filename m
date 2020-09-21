From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Mon, 21 Sep 2020 17:01:05 +0000
Message-ID: <97781.r492811633@nixpkgs.nixlore.dev>
In-Reply-To: <97781@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#pullrequestreview-492811633
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you forgot to add the lock file
```
cannot read '/nix/store/mx7qc6dlazvkgmmpji315y6pih7jkmhx-source/app/package.json', since path '/nix/store/j4xpz54q58kk3m4xgw7lbrf24iypa7iz-source.drv' is not valid, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-3/lib/trivial.nix:282:24
```

Also, do you mind squishing all the node commits into a single one:
```
vimPlugins.markdown-preview: enable node support
```

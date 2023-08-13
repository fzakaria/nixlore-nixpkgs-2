From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-nuke: 2.22.1 -> 2.23.0
Date: Sun, 13 Aug 2023 01:39:00 +0000
Message-ID: <245814.c1676178594@nixpkgs.nixlore.dev>
In-Reply-To: <245814@nixpkgs.nixlore.dev>
References: <245814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245814#issuecomment-1676178594
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't build it well.
```
error: builder for '/nix/store/lm0bn1y5cw951gm6fmqi5098a5w2smws-aws-nuke-2.23.0-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/gemnasium/logrus-graylog-hook/v3 v3.1.0
       > go: downloading github.com/davecgh/go-spew v1.1.1
       > go: downloading github.com/pmezard/go-difflib v1.0.0
       > go: downloading github.com/jmespath/go-jmespath v0.4.0
       > go: downloading github.com/inconshreveable/mousetrap v1.1.0
       > go: downloading github.com/spf13/pflag v1.0.5
       > github.com/rebuy-de/aws-nuke/v2/resources tested by
       >       github.com/rebuy-de/aws-nuke/v2/resources.test imports
       >         github.com/rebuy-de/aws-nuke/v2/mocks/mock_cloudformationiface: no required module provides package github.com/rebuy-de/aws-nuke/v2/mocks/mock_cloudformationiface; to add it:
       >         go get github.com/rebuy-de/aws-nuke/v2/mocks/mock_cloudformationiface
       For full logs, run 'nix-store -l /nix/store/lm0bn1y5cw951gm6fmqi5098a5w2smws-aws-nuke-2.23.0-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/qjhkwxrmwf0jywpg8k5cdp65nw13r33c-aws-nuke-2.23.0.drv' failed to build
```

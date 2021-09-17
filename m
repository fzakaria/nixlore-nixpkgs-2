From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] element-{web,desktop}: 1.8.4 -> 1.8.5
Date: Fri, 17 Sep 2021 23:10:38 +0000
Message-ID: <138331.r757910420@nixpkgs.nixlore.dev>
In-Reply-To: <138331@nixpkgs.nixlore.dev>
References: <138331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138331#pullrequestreview-757910420
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like were are missing a commit which enables darwin support:

```
nonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/pkgs/applications/networking/instant-messengers/element/element-desktop.nix:1:1 called without required argument 'Security', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/lib/customisation.nix:69:16
```

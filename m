From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.1.2 -> 2.2.0
Date: Tue, 29 Nov 2022 04:37:09 +0000
Message-ID: <203547.r1196876375@nixpkgs.nixlore.dev>
In-Reply-To: <203547@nixpkgs.nixlore.dev>
References: <203547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203547#pullrequestreview-1196876375
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, tested local build and execution on x86_64-linux with:

```
$ nix build --impure 'github:ddelabru/nixpkgs/vcv-rack#vcv-rack'
$ ./result/bin/Rack
```

All green.

Reviewed-by: jpotier <jpotier@users.noreply.github.com>

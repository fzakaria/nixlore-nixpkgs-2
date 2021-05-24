From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.1.0 -> 3.3.0
Date: Mon, 24 May 2021 15:08:59 +0000
Message-ID: <123900.c847109194@nixpkgs.nixlore.dev>
In-Reply-To: <123900@nixpkgs.nixlore.dev>
References: <123900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123900#issuecomment-847109194
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got this from our ops: `this specific release was paused halfway through due to a GHA failure` so I can't totally rule out that you may have observed an incorrect binary. 

You should be getting a correct binary now though. Does this work the same for you?

```
$ curl -L https://get.pulumi.com/releases/sdk/pulumi-v3.3.0-linux-x64.tar.gz --output pulumi-v3.3.0-linux-x64.tar.gz
$ nix-hash --flat --type sha256 pulumi-v3.3.0-linux-x64.tar.gz 
06c748dfa41d8e93808e5f363170f3b57550582f14a07b3a2d86dcf5f83f984d
```

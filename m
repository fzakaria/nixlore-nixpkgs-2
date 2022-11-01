From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: add dhtBootstrapNodes option
Date: Tue, 01 Nov 2022 18:49:17 +0000
Message-ID: <199016.c1298962248@nixpkgs.nixlore.dev>
In-Reply-To: <199016@nixpkgs.nixlore.dev>
References: <199016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199016#issuecomment-1298962248
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So stupid it's not even wrong.
```
error: option services.transmission.dhtBootstrapNodes description uses DocBook
error: option services.transmission.dhtBootstrapNodes.*.host description uses DocBook
error: option services.transmission.dhtBootstrapNodes.*.port description uses DocBook
...
>   example.enable = mkEnableOption (lib.mdDoc ''your thing'');
```

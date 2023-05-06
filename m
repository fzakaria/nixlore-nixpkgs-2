From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unxip: init at 2.1
Date: Sat, 06 May 2023 20:51:27 +0000
Message-ID: <230390.c1537221176@nixpkgs.nixlore.dev>
In-Reply-To: <230390@nixpkgs.nixlore.dev>
References: <230390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230390#issuecomment-1537221176
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can ofborg be wrong? I tested both locally on `x86_64-darwin` and on the community `aarch64-darwin` box, and both rebuilds are small:

```
these 3 derivations will be built:
  /nix/store/k7fzysmg9rag6nrlk23ab0fx6wwdi38w-apple-framework-Compression-11.0.0.drv
  /nix/store/za073wchlixldbzpp21y8nlmmb56sjwl-source.drv
  /nix/store/smspp7l645ihf965953q0y0xzscyhwjl-unxip-2.1.drv
```

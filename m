From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR22 and R23: upgrade wxGTK to 3.1
Date: Mon, 20 Jul 2020 11:29:41 +0000
Message-ID: <93522.c660970867@nixpkgs.nixlore.dev>
In-Reply-To: <93522@nixpkgs.nixlore.dev>
References: <93522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93522#issuecomment-660970867
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scratch that, it doesn't work.. forgot to put `./` in front of the `erl` :man_facepalming: 

```
=ERROR REPORT==== 20-Jul-2020::13:29:06.443614 ===
ERROR: Could not find 'wxe_driver.so' in: /nix/store/4wf3hrbv6h9nhaipfm50fh3f6hw444mc-erlang-23.0.2/lib/erlang/lib/wx-1.9.1/priv
```

Apparently it's not building the driver anymore. I'll see if I can find out why.

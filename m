From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_1: drop
Date: Tue, 01 Nov 2022 15:40:11 +0000
Message-ID: <198637.c1298724972@nixpkgs.nixlore.dev>
In-Reply-To: <198637@nixpkgs.nixlore.dev>
References: <198637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198637#issuecomment-1298724972
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` specific, guessing was already happening in master?

```
[ 55%] Linking C executable transmission-test-bitfield
Undefined symbols for architecture arm64:
  "_iconv", referenced from:
      _tr_utf8clean in libtransmission.a(utils.c.o)
  "_iconv_close", referenced from:
      _tr_utf8clean in libtransmission.a(utils.c.o)
  "_iconv_open", referenced from:
      _tr_utf8clean in libtransmission.a(utils.c.o)
```

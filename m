From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20230613 -> 20230808
Date: Tue, 08 Aug 2023 19:22:17 +0000
Message-ID: <247980.r1567986444@nixpkgs.nixlore.dev>
In-Reply-To: <247980@nixpkgs.nixlore.dev>
References: <247980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247980#pullrequestreview-1567986444
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Boots successfully on my `i5-1135G7`.

kernel logs, before/after:

```
kernel: microcode: sig=0x806c1, pf=0x80, revision=0xaa
kernel: microcode: Microcode Update Driver: v2.2.
```

```
kernel: microcode: sig=0x806c1, pf=0x80, revision=0xac
kernel: microcode: Microcode Update Driver: v2.2.
```

`/proc/cpuinfo`, before/after
```
microcode	: 0xaa
```

```
microcode	: 0xac
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>

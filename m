From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 11 Dec 2020 19:10:36 +0000
Message-ID: <89775.c743372543@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-743372543
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the newest commit but it fails to build `openjdk-11.0.9+11`, which I assume is unrelated to the changes in this PR:
```
* For target hotspot_variant-server_libjvm_objs_ad_x86.o:
{standard input}: Assembler messages:
{standard input}: Internal error (Segmentation fault).
Please report this bug.
* For target hotspot_variant-server_libjvm_objs_barrierSetC2.o:
/build/source/src/hotspot/share/gc/shared/c2/barrierSetC2.cpp:635:1: internal compiler error: Segmentation fault
  635 | }
      | ^
```
Would love to test this PR but not sure what I can do.

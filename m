From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.redis: make checkPhase pass
Date: Sun, 04 Dec 2022 00:50:26 +0000
Message-ID: <203815.c1336289550@nixpkgs.nixlore.dev>
In-Reply-To: <203815@nixpkgs.nixlore.dev>
References: <203815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203815#issuecomment-1336289550
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails for me, nixos x86_64 with:

```
*** [err]: AOF will open a temporary INCR AOF to accumulate data until the first AOFRW success when AOF is dynamically enabled in tests/integration/aof-multi-part.tcl
Expected 'file appendonly.aof.2.base.rdb seq 2 type b' to be equal to 'file appendonly.aof.1.base.rdb seq 1 type b' (context: type source line 125 file /build/redis-7.0.5/tests/support/aofmanifest.tcl cmd {assert_equal [lindex $lines $i] [lindex $content $i]} proc ::assert_aof_manifest_content level 2)
```

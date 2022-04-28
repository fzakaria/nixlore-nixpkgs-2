From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 100.0.4896.127 -> 101.0.4951.41
Date: Thu, 28 Apr 2022 19:14:05 +0000
Message-ID: <170798.c1112566652@nixpkgs.nixlore.dev>
In-Reply-To: <170798@nixpkgs.nixlore.dev>
References: <170798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170798#issuecomment-1112566652
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @michaeladler (CI didn't ping)

LGTM so far:
```
patchPhase completed in 1 minutes 32 seconds
configuring
Done. Made 16861 targets from 2809 files in 4817ms
building
ninja: Entering directory `out/Release'
[1865/1865] LINK ./mksnapshot.stampmksnapshot.stamptamp.stamporm_v8.oKK)fault)
ninja: Entering directory `out/Release'
[3/3] LINK ./chrome_sandboxome_sandbox/sandbox.o_linux.o
ninja: Entering directory `out/Release'
[6425/48453] CC obj/third_party/fontconfig/fontconfig/fcxml.oKKKreak.oolpers/bundle.stampoolchain/linux/unbundle:default)ampoolchain/linux/unbundle:default)[Kfault)ault)undle:default)imization_guide_internals.mojom-webui.js
../../third_party/fontconfig/src/src/fcxml.c:3609:6: warning: ignoring return value of function declared with 'warn_unused_result' attribute [-Wunused-result]
            strerror_r (errno_, ebuf, BUFSIZ);
            ^~~~~~~~~~  ~~~~~~~~~~~~~~~~~~~~
1 warning generated.
```

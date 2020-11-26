From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: 1.17.2 -> 1.17.3
Date: Thu, 26 Nov 2020 18:54:06 +0000
Message-ID: <105059.c734442906@nixpkgs.nixlore.dev>
In-Reply-To: <105059@nixpkgs.nixlore.dev>
References: <105059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105059#issuecomment-734442906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105059` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- qtox
```
make[2]: *** [CMakeFiles/qtox_static_autogen.dir/build.make:3037: ar.qm] Segmentation fault: 11
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/qtox_static_autogen.dir/build.make:3041: be.qm] Segmentation fault: 11
make[2]: *** [CMakeFiles/qtox_static_autogen.dir/build.make:3045: bg.qm] Segmentation fault: 11
make[2]: *** [CMakeFiles/qtox_static_autogen.dir/build.make:3049: cs.qm] Segmentation fault: 11
make[1]: *** [CMakeFiles/Makefile2:993: CMakeFiles/qtox_static_autogen.dir/all] Error 2
make: *** [Makefile:160: all] Error 2
```
Fixed by #105065

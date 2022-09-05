From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Mon, 05 Sep 2022 01:11:26 +0000
Message-ID: <183763.r1095758879@nixpkgs.nixlore.dev>
In-Reply-To: <183763@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#pullrequestreview-1095758879
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build on ofborg is failing, and I get the same failure locally:

```
error: builder for '/nix/store/svw1izkb2xmr18flk613cpdcsg8f0xhk-jetbrains-jdk-17.0.3-b469.37.drv' failed with exit code 1;
       last 10 log lines:
       > unpackPhase completed in 1 minutes 2 seconds
       > patching sources
       > configuring
       > configure flags: --prefix=/nix/store/5llzkmsmllzycs7a5bv9iwpxamszvxin-jetbrains-jdk-17.0.3-b469.37
       > Runnable configure script is not present
       > Generating runnable configure script at /private/tmp/nix-build-jetbrains-jdk-17.0.3-b469.37.drv-0/source/build/.configure-support/generated-configure.sh
       >
       > Autoconf is not found on the PATH (/nix/store/v4fybh0lri7qdq9bplq2hdp24a7lygd1-unzip-6.0/bin:/nix/store/h7066bap24anl14mmc3539xqfhhcsfyf-clang-wrapper-11.1.0/bin:/nix/store/lpysf2qn09j9nyd4l7s3xjww6qhmqa1i-clang-11.1.0/bin:/nix/store/3mfkgajns47hfv0diihzi2scwl4hm2fl-coreutils-9.1/bin:/nix/store/gw88v0jnfykhm3vgcy0c5q80ljip9i6x-cctools-binutils-darwin-wrapper-949.0.1/bin:/nix/store/nq7dispfy6jj8m56963b5w990djs431y-cctools-binutils-darwin-949.0.1/bin:/nix/store/3mfkgajns47hfv0diihzi2scwl4hm2fl-coreutils-9.1/bin:/nix/store/8d0wgshdr8qa81ylani8kyld6ap317cl-findutils-4.9.0/bin:/nix/store/4d236ml1h032wr2vglnldbjkapcrhw2d-diffutils-3.8/bin:/nix/store/vb661ycg7yvg7mvfy27z78j2dv29760w-gnused-4.8/bin:/nix/store/jdvpk1v5a1bbzfjm510b97p0bh7vnc5q-gnugrep-3.7/bin:/nix/store/1rkr80jzyilhw7mcasqfs9i8hcz3wpc0-gawk-5.1.1/bin:/nix/store/bi4ffmv3hxzpdy4jqcm15n36plmv6k7g-gnutar-1.34/bin:/nix/store/rjk7n53h36yzk55vy218nw32y3h51rkz-gzip-1.12/bin:/nix/store/mcj3cypgv0pramf11a3pwazlyg1iyfg8-bzip2-1.0.8-bin/bin:/nix/store/yflpngzrwq9imh90wy6p7r8jysg6x5w4-gnumake-4.3/bin:/nix/store/db7n4xkfng8y4c3klp6bjppaws3rphq6-bash-5.1-p16/bin:/nix/store/lmkwb03xcz7z4np5kanq56svm8k95kz2-patch-2.7.6/bin:/nix/store/dvvvwv9m34sylq63nnx0d4rjsbps773v-xz-5.2.5-bin/bin:/nix/store/q7nqswqxq8fjp2qd9yi9jw0qnw2vpc3g-file-5.42/bin), and AUTOCONF is not set.
       > You need autoconf to be able to generate a runnable configure script.
       > Error: Cannot find autoconf
       For full logs, run 'nix log /nix/store/svw1izkb2xmr18flk613cpdcsg8f0xhk-jetbrains-jdk-17.0.3-b469.37.drv'.
```

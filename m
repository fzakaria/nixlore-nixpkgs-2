From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically mark packages broken
Date: Thu, 01 Dec 2022 21:18:14 +0000
Message-ID: <185049.c1334457220@nixpkgs.nixlore.dev>
In-Reply-To: <185049@nixpkgs.nixlore.dev>
References: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049#issuecomment-1334457220
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/203997 for a first PR related to this. Tool is very much WIP still, but hopefully you find it a good start.

I also generated a list:

List of broken packages (sorted by broken since)
```
build 199448715 was last successful at 2017-08-21 00:45:49 (status 1): tennix.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tennix.aarch64-linux
build 199362798 was last successful at 2018-10-18 14:19:37 (status 1): gradm.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gradm.aarch64-linux
build 199371383 was last successful at 2019-02-20 11:23:48 (status 1): urbit.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/urbit.aarch64-linux
build 199357639 was last successful at 2019-04-18 15:03:09 (status 1): libaosd.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/libaosd.x86_64-darwin
build 199438688 was last successful at 2020-06-25 23:35:01 (status 1): tests.cc-multilib-clang.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-multilib-clang.x86_64-linux
build 199447342 was last successful at 2020-06-25 23:43:31 (status 1): OVMF.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/OVMF.x86_64-darwin
build 199238452 was last successful at 2020-08-29 13:54:18 (status 1): tippecanoe.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tippecanoe.aarch64-linux
build 199444770 was last successful at 2020-09-13 09:48:03 (status 1): pivx.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/pivx.x86_64-linux
build 199422637 was last successful at 2020-12-06 12:12:10 (status 1): pivxd.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/pivxd.x86_64-linux
build 199374974 was last successful at 2020-12-23 19:12:28 (status 1): opae.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/opae.x86_64-linux
build 199432250 was last successful at 2021-04-09 18:50:35 (status 1): htmldoc.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/htmldoc.x86_64-darwin
build 199298246 was last successful at 2021-06-17 07:04:38 (status 1): qbe.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/qbe.aarch64-darwin
build 199378134 was last successful at 2021-06-26 15:22:38 (status 1): muso.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/muso.x86_64-linux
build 199416836 was last successful at 2021-07-05 22:46:11 (status 1): prayer.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/prayer.aarch64-linux
build 199343384 was last successful at 2021-07-05 22:49:17 (status 1): prayer.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/prayer.x86_64-linux
build 199312013 was last successful at 2021-07-06 04:50:02 (status 1): pycoin.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/pycoin.aarch64-darwin
build 199295051 was last successful at 2021-08-19 02:33:45 (status 1): lib3mf.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lib3mf.aarch64-darwin
build 199410298 was last successful at 2021-09-24 18:51:27 (status 1): libpointmatcher.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/libpointmatcher.x86_64-linux
build 198985195 was last successful at 2021-09-24 18:58:16 (status 1): lwan.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/lwan.aarch64-linux
build 199109289 was last successful at 2021-09-26 20:36:19 (status 1): qnotero.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/qnotero.x86_64-darwin
build 199397919 was last successful at 2021-09-26 20:40:48 (status 1): sad.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/sad.aarch64-linux
build 199302156 was last successful at 2021-10-05 23:12:58 (status 1): sbcl_2_0_8.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/sbcl_2_0_8.aarch64-darwin
build 199109350 was last successful at 2021-11-07 14:26:42 (status 1): magnetophonDSP.ConstantDetuneChorus.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/magnetophonDSP.ConstantDetuneChorus.x86_64-linux
build 199109321 was last successful at 2021-11-10 00:56:25 (status 1): faustStk.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/faustStk.x86_64-linux
build 199389878 was last successful at 2021-12-03 02:19:53 (status 1): uhd3_5.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/uhd3_5.x86_64-linux
build 199328822 was last successful at 2021-12-16 22:22:48 (status 1): metricbeat7.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/metricbeat7.x86_64-darwin
build 199438639 was last successful at 2021-12-21 13:54:28 (status 1): clpm.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/clpm.x86_64-linux
build 199329085 was last successful at 2021-12-25 18:22:51 (status 1): pangomm_2_42.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/pangomm_2_42.x86_64-linux
build 199440068 was last successful at 2022-01-09 05:29:42 (status 1): mono5.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/mono5.aarch64-linux
build 199395151 was last successful at 2022-01-09 05:33:01 (status 1): urbit.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/urbit.x86_64-linux
build 199441874 was last successful at 2022-02-02 09:09:59 (status 1): tartan.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tartan.aarch64-linux
build 199342078 was last successful at 2022-02-02 09:13:08 (status 1): tartan.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tartan.x86_64-linux
build 199106004 was last successful at 2022-02-10 20:22:14 (status 1): dino.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/dino.x86_64-darwin
build 199386827 was last successful at 2022-02-10 20:32:19 (status 1): icon-library.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/icon-library.x86_64-darwin
build 199288332 was last successful at 2022-02-11 01:10:22 (status 1): dino.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/dino.aarch64-darwin
build 199307478 was last successful at 2022-02-11 01:12:39 (status 1): icon-library.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/icon-library.aarch64-darwin
build 199336137 was last successful at 2022-03-15 23:20:50 (status 1): tests.cc-wrapper-libcxx-8.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-8.x86_64-linux
build 199332796 was last successful at 2022-03-15 23:21:23 (status 1): tests.cc-wrapper-libcxx.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx.aarch64-linux
build 199351786 was last successful at 2022-03-15 23:21:59 (status 1): tests.cc-wrapper-clang-5.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-5.aarch64-linux
build 199358260 was last successful at 2022-03-15 23:22:47 (status 1): tests.cc-wrapper-clang.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang.x86_64-linux
build 199426818 was last successful at 2022-03-15 23:23:18 (status 1): tests.cc-wrapper-libcxx-9.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-9.x86_64-linux
build 199341180 was last successful at 2022-03-15 23:23:28 (status 1): tests.cc-wrapper-clang-9.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-9.aarch64-linux
build 199343379 was last successful at 2022-03-15 23:23:54 (status 1): tests.cc-wrapper-clang-8.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-8.aarch64-linux
build 199427975 was last successful at 2022-03-15 23:24:00 (status 1): tests.cc-wrapper-libcxx-6.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-6.aarch64-linux
build 199437859 was last successful at 2022-03-15 23:24:29 (status 1): irods.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/irods.x86_64-linux
build 199378612 was last successful at 2022-03-15 23:24:42 (status 1): tests.cc-wrapper-libcxx.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx.x86_64-linux
build 199401616 was last successful at 2022-03-15 23:24:47 (status 1): tests.cc-wrapper-clang-9.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-9.x86_64-linux
build 199383187 was last successful at 2022-03-15 23:26:39 (status 1): tests.cc-wrapper-libcxx-5.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-5.x86_64-linux
build 199417483 was last successful at 2022-03-15 23:26:49 (status 1): irods.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/irods.aarch64-linux
build 199323127 was last successful at 2022-03-15 23:29:03 (status 1): tests.cc-wrapper-clang.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang.aarch64-linux
build 199385843 was last successful at 2022-03-15 23:30:16 (status 1): openimagedenoise_1_2_x.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/openimagedenoise_1_2_x.x86_64-linux
build 199444108 was last successful at 2022-03-15 23:31:11 (status 1): tests.cc-wrapper-clang-6.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-6.x86_64-linux
build 199333972 was last successful at 2022-03-15 23:31:11 (status 1): tests.cc-wrapper-clang-7.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-7.x86_64-linux
build 199439841 was last successful at 2022-03-15 23:31:43 (status 1): tests.cc-wrapper-clang-5.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-5.x86_64-linux
build 199375808 was last successful at 2022-03-15 23:33:28 (status 1): tests.cc-wrapper-libcxx-8.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-8.aarch64-linux
build 199339871 was last successful at 2022-03-15 23:33:54 (status 1): tests.cc-wrapper-libcxx-7.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-7.x86_64-linux
build 199329477 was last successful at 2022-03-15 23:36:08 (status 1): tests.cc-wrapper-libcxx-9.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-9.aarch64-linux
build 199352419 was last successful at 2022-03-15 23:37:21 (status 1): tests.cc-wrapper-clang-7.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-7.aarch64-linux
build 199322817 was last successful at 2022-03-15 23:37:27 (status 1): tests.cc-wrapper-libcxx-5.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-5.aarch64-linux
build 199442946 was last successful at 2022-03-15 23:39:05 (status 1): tests.cc-wrapper-clang-6.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-6.aarch64-linux
build 199368597 was last successful at 2022-03-15 23:39:13 (status 1): tests.cc-wrapper-clang-8.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-clang-8.x86_64-linux
build 199421849 was last successful at 2022-03-15 23:39:18 (status 1): tests.cc-wrapper-libcxx-6.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper-libcxx-6.x86_64-linux
build 199298140 was last successful at 2022-03-16 00:27:16 (status 1): symengine.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/symengine.aarch64-darwin
build 199411277 was last successful at 2022-03-23 04:57:46 (status 1): cryptomator.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/cryptomator.aarch64-linux
build 199333231 was last successful at 2022-03-26 17:35:28 (status 1): libfive.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/libfive.x86_64-darwin
build 199324442 was last successful at 2022-03-26 17:38:17 (status 1): ao.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/ao.x86_64-darwin
build 199338662 was last successful at 2022-04-03 01:47:21 (status 1): syncterm.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/syncterm.x86_64-linux
build 199419284 was last successful at 2022-04-12 19:27:02 (status 1): mrustc-bootstrap.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/mrustc-bootstrap.x86_64-linux
build 199335697 was last successful at 2022-04-12 19:27:22 (status 1): libsForQt512.qca-qt5.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/libsForQt512.qca-qt5.x86_64-linux
build 199322448 was last successful at 2022-04-12 19:27:22 (status 1): webrtc-audio-processing_1.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/webrtc-audio-processing_1.x86_64-linux
build 199439898 was last successful at 2022-04-12 19:27:25 (status 1): oxen.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/oxen.x86_64-linux
build 199337559 was last successful at 2022-04-12 19:27:27 (status 1): ifcopenshell.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ifcopenshell.x86_64-linux
build 199443675 was last successful at 2022-04-12 19:27:39 (status 1): onioncircuits.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/onioncircuits.aarch64-linux
build 199358909 was last successful at 2022-04-12 19:28:04 (status 1): hobbes.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hobbes.x86_64-linux
build 199432032 was last successful at 2022-04-12 19:28:10 (status 1): dl-poly-classic-mpi.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/dl-poly-classic-mpi.x86_64-linux
build 199418092 was last successful at 2022-04-12 19:29:58 (status 1): xml-tooling-c.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/xml-tooling-c.x86_64-darwin
build 199345504 was last successful at 2022-04-12 19:30:10 (status 1): libsForQt514.qtwebengine.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/libsForQt514.qtwebengine.x86_64-linux
build 199359195 was last successful at 2022-04-12 19:30:52 (status 1): retroshare.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/retroshare.x86_64-linux
build 199366462 was last successful at 2022-04-12 19:34:14 (status 1): libsForQt512.qca-qt5.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/libsForQt512.qca-qt5.aarch64-linux
build 199433729 was last successful at 2022-04-12 19:34:23 (status 1): miniaudicle.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/miniaudicle.x86_64-linux
build 199330785 was last successful at 2022-04-12 19:34:43 (status 1): libsForQt514.qt5.qtwebengine.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/libsForQt514.qt5.qtwebengine.x86_64-linux
build 198166662 was last successful at 2022-04-12 19:34:52 (status 1): grub4dos.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/grub4dos.x86_64-linux
build 199334938 was last successful at 2022-04-12 19:36:42 (status 1): nano-wallet.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/nano-wallet.x86_64-linux
build 199415453 was last successful at 2022-04-12 19:37:27 (status 1): onioncircuits.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/onioncircuits.x86_64-linux
build 199389937 was last successful at 2022-04-12 19:37:29 (status 1): qt514.qtwebengine.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/qt514.qtwebengine.x86_64-linux
build 199304730 was last successful at 2022-04-13 05:58:07 (status 1): xml-tooling-c.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/xml-tooling-c.aarch64-darwin
build 199402688 was last successful at 2022-04-19 07:27:42 (status 1): devilutionx.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/devilutionx.aarch64-linux
build 199973035 was last successful at 2022-05-02 20:33:21 (status 1): cmdstan.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cmdstan.aarch64-darwin
build 199299451 was last successful at 2022-05-06 10:14:43 (status 1): racket-minimal.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/racket-minimal.aarch64-darwin
build 199305711 was last successful at 2022-05-17 20:20:48 (status 1): bsnes-hd.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bsnes-hd.aarch64-darwin
build 199307996 was last successful at 2022-05-23 21:48:20 (status 1): cln.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cln.aarch64-darwin
build 199294230 was last successful at 2022-05-23 21:50:44 (status 1): tab-rs.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/tab-rs.aarch64-darwin
build 199436872 was last successful at 2022-06-02 10:28:04 (status 1): crossfire-server.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/crossfire-server.x86_64-linux
build 200315435 was last successful at 2022-06-02 10:29:43 (status 1): xfitter.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/xfitter.aarch64-linux
build 199355460 was last successful at 2022-06-02 10:29:57 (status 1): ifcopenshell.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ifcopenshell.aarch64-linux
build 199442743 was last successful at 2022-06-02 10:30:22 (status 1): sct.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/sct.aarch64-linux
build 199398397 was last successful at 2022-06-02 10:33:57 (status 1): crossfire-server.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/crossfire-server.aarch64-linux
build 200315439 was last successful at 2022-06-02 10:35:53 (status 1): hepmc3.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hepmc3.aarch64-linux
build 199379497 was last successful at 2022-06-02 10:39:44 (status 1): qv2ray.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/qv2ray.x86_64-darwin
build 199415178 was last successful at 2022-06-02 10:40:11 (status 1): goaccess.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/goaccess.x86_64-darwin
build 198238993 was last successful at 2022-06-04 12:38:00 (status 1): armTrustedFirmwareTools.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/armTrustedFirmwareTools.x86_64-linux
build 199332591 was last successful at 2022-06-09 17:15:19 (status 1): cjdns.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/cjdns.aarch64-linux
build 199338614 was last successful at 2022-06-19 08:39:27 (status 1): timetagger.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/timetagger.aarch64-linux
build 199432620 was last successful at 2022-06-19 08:41:26 (status 1): timetagger.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/timetagger.x86_64-linux
build 199445091 was last successful at 2022-06-28 01:12:48 (status 1): netcdfcxx4.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/netcdfcxx4.x86_64-darwin
build 199342789 was last successful at 2022-06-28 01:16:59 (status 1): wesnoth.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/wesnoth.x86_64-darwin
build 199431365 was last successful at 2022-06-28 01:17:05 (status 1): netcdfcxx4.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/netcdfcxx4.aarch64-linux
build 199379326 was last successful at 2022-06-28 01:21:34 (status 1): wesnoth-dev.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/wesnoth-dev.x86_64-darwin
build 199361396 was last successful at 2022-06-28 01:23:24 (status 1): netcdfcxx4.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/netcdfcxx4.x86_64-linux
build 199435556 was last successful at 2022-06-28 01:26:31 (status 1): ratman.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/ratman.x86_64-darwin
build 199314584 was last successful at 2022-06-28 07:55:50 (status 1): wesnoth.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/wesnoth.aarch64-darwin
build 199289346 was last successful at 2022-06-28 07:56:04 (status 1): netcdfcxx4.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/netcdfcxx4.aarch64-darwin
build 199287304 was last successful at 2022-06-28 07:58:41 (status 1): wesnoth-dev.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/wesnoth-dev.aarch64-darwin
build 199362815 was last successful at 2022-07-08 09:43:11 (status 1): awsweeper.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/awsweeper.x86_64-darwin
build 199398330 was last successful at 2022-07-08 09:43:46 (status 1): go-libp2p-daemon.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/go-libp2p-daemon.x86_64-darwin
build 199424666 was last successful at 2022-07-08 09:43:58 (status 1): cayley.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/cayley.x86_64-darwin
build 199327103 was last successful at 2022-07-08 09:44:01 (status 1): dave.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/dave.x86_64-darwin
build 199427941 was last successful at 2022-07-08 09:44:06 (status 1): awsrm.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/awsrm.x86_64-darwin
build 199410431 was last successful at 2022-07-08 09:44:20 (status 1): shopify-themekit.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/shopify-themekit.x86_64-darwin
build 199404821 was last successful at 2022-07-08 09:44:34 (status 1): kubei.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/kubei.x86_64-darwin
build 199389205 was last successful at 2022-07-08 09:44:41 (status 1): kube-prompt.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/kube-prompt.x86_64-darwin
build 199407512 was last successful at 2022-07-08 09:45:00 (status 1): packet-sd.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/packet-sd.x86_64-darwin
build 199347714 was last successful at 2022-07-08 09:45:01 (status 1): umoci.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/umoci.x86_64-darwin
build 199398862 was last successful at 2022-07-08 09:45:05 (status 1): mynewt-newt.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/mynewt-newt.x86_64-darwin
build 199402844 was last successful at 2022-07-08 09:45:27 (status 1): terraform-lsp.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/terraform-lsp.x86_64-darwin
build 199348348 was last successful at 2022-07-08 09:45:30 (status 1): awsls.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/awsls.x86_64-darwin
build 199351817 was last successful at 2022-07-08 09:45:30 (status 1): lokalise2-cli.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/lokalise2-cli.x86_64-darwin
build 199431341 was last successful at 2022-07-08 09:45:58 (status 1): nixStatic.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/nixStatic.aarch64-linux
build 199357790 was last successful at 2022-07-08 09:45:58 (status 1): out-of-tree.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/out-of-tree.x86_64-darwin
build 199363791 was last successful at 2022-07-08 09:46:05 (status 1): perkeep.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/perkeep.x86_64-darwin
build 199368803 was last successful at 2022-07-08 09:46:09 (status 1): gitjacker.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gitjacker.x86_64-darwin
build 199336201 was last successful at 2022-07-08 09:46:23 (status 1): prow.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prow.x86_64-darwin
build 199448368 was last successful at 2022-07-08 09:46:30 (status 1): kail.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/kail.x86_64-darwin
build 199380737 was last successful at 2022-07-08 09:46:32 (status 1): keybase.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/keybase.x86_64-darwin
build 199414307 was last successful at 2022-07-08 09:46:33 (status 1): cloudbrute.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/cloudbrute.x86_64-darwin
build 199407153 was last successful at 2022-07-08 09:47:02 (status 1): stabber.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/stabber.x86_64-darwin
build 199335471 was last successful at 2022-07-08 09:47:17 (status 1): lifecycled.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/lifecycled.x86_64-darwin
build 199416929 was last successful at 2022-07-08 09:47:22 (status 1): prometheus-jitsi-exporter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prometheus-jitsi-exporter.x86_64-darwin
build 199442217 was last successful at 2022-07-08 09:47:26 (status 1): pixiecore.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pixiecore.x86_64-darwin
build 199349793 was last successful at 2022-07-08 09:47:32 (status 1): mdr.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/mdr.x86_64-darwin
build 199362178 was last successful at 2022-07-08 09:47:45 (status 1): writefreely.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/writefreely.x86_64-darwin
build 199402599 was last successful at 2022-07-08 09:47:55 (status 1): prometheus-rtl_433-exporter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prometheus-rtl_433-exporter.x86_64-darwin
build 199446047 was last successful at 2022-07-08 09:48:02 (status 1): qrcp.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/qrcp.x86_64-darwin
build 199443752 was last successful at 2022-07-08 09:48:36 (status 1): docker-machine-xhyve.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/docker-machine-xhyve.x86_64-darwin
build 199372384 was last successful at 2022-07-08 09:48:39 (status 1): goflow.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/goflow.x86_64-darwin
build 199438304 was last successful at 2022-07-08 09:48:59 (status 1): cargo-deb.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/cargo-deb.aarch64-linux
build 199322744 was last successful at 2022-07-08 09:49:06 (status 1): img-cat.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/img-cat.x86_64-darwin
build 199413328 was last successful at 2022-07-08 09:49:29 (status 1): dcrd.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/dcrd.x86_64-darwin
build 199392799 was last successful at 2022-07-08 09:49:36 (status 1): ultralist.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/ultralist.x86_64-darwin
build 199430681 was last successful at 2022-07-08 09:49:46 (status 1): cameradar.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/cameradar.x86_64-darwin
build 199353090 was last successful at 2022-07-08 09:50:39 (status 1): prometheus-collectd-exporter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prometheus-collectd-exporter.x86_64-darwin
build 199437169 was last successful at 2022-07-08 09:50:41 (status 1): oneshot.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/oneshot.x86_64-darwin
build 199390522 was last successful at 2022-07-08 09:50:57 (status 1): honeytrap.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/honeytrap.x86_64-darwin
build 199430721 was last successful at 2022-07-08 09:51:07 (status 1): webwormhole.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/webwormhole.x86_64-darwin
build 199339123 was last successful at 2022-07-08 09:51:09 (status 1): meme-image-generator.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/meme-image-generator.x86_64-darwin
build 199362911 was last successful at 2022-07-08 09:51:16 (status 1): git-subtrac.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/git-subtrac.x86_64-darwin
build 199346373 was last successful at 2022-07-08 09:51:20 (status 1): gosh.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gosh.x86_64-darwin
build 199423340 was last successful at 2022-07-08 09:51:28 (status 1): ssh-chat.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/ssh-chat.x86_64-darwin
build 199418805 was last successful at 2022-07-08 09:51:30 (status 1): devd.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/devd.x86_64-darwin
build 199362183 was last successful at 2022-07-08 09:51:32 (status 1): rustracer.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/rustracer.aarch64-linux
build 199365466 was last successful at 2022-07-08 09:51:33 (status 1): dcrwallet.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/dcrwallet.x86_64-darwin
build 199401038 was last successful at 2022-07-08 09:51:38 (status 1): nginx-sso.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/nginx-sso.x86_64-darwin
build 199412275 was last successful at 2022-07-08 09:51:45 (status 1): brig.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/brig.x86_64-darwin
build 199429199 was last successful at 2022-07-08 09:51:46 (status 1): gsctl.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gsctl.x86_64-darwin
build 199391577 was last successful at 2022-07-08 09:51:50 (status 1): yubihsm-connector.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/yubihsm-connector.x86_64-darwin
build 199367297 was last successful at 2022-07-08 09:51:54 (status 1): webhook.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/webhook.x86_64-darwin
build 199397954 was last successful at 2022-07-08 09:52:02 (status 1): prometheus-lnd-exporter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prometheus-lnd-exporter.x86_64-darwin
build 199389131 was last successful at 2022-07-08 09:52:04 (status 1): podgrab.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/podgrab.x86_64-darwin
build 199351153 was last successful at 2022-07-08 09:52:10 (status 1): chopchop.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/chopchop.x86_64-darwin
build 199429883 was last successful at 2022-07-08 09:52:37 (status 1): guardian-agent.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/guardian-agent.x86_64-darwin
build 199409514 was last successful at 2022-07-08 09:52:44 (status 1): cli53.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/cli53.x86_64-darwin
build 199321474 was last successful at 2022-07-08 09:52:46 (status 1): pgcenter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pgcenter.x86_64-darwin
build 199439110 was last successful at 2022-07-08 09:52:51 (status 1): gst.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gst.x86_64-darwin
build 199393248 was last successful at 2022-07-08 09:52:58 (status 1): zgrab2.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/zgrab2.x86_64-darwin
build 199341362 was last successful at 2022-07-08 09:53:10 (status 1): rustracer.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/rustracer.x86_64-linux
build 199320617 was last successful at 2022-07-08 09:53:25 (status 1): rustracer.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/rustracer.x86_64-darwin
build 199364885 was last successful at 2022-07-08 09:53:47 (status 1): wally-cli.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/wally-cli.x86_64-darwin
build 199340855 was last successful at 2022-07-08 09:53:50 (status 1): reg.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/reg.x86_64-darwin
build 199429163 was last successful at 2022-07-08 09:53:55 (status 1): ssmsh.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/ssmsh.x86_64-darwin
build 199377287 was last successful at 2022-07-08 09:54:12 (status 1): sammler.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/sammler.x86_64-darwin
build 199387213 was last successful at 2022-07-08 09:54:20 (status 1): uroboros.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/uroboros.x86_64-darwin
build 199333031 was last successful at 2022-07-08 09:54:26 (status 1): senv.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/senv.x86_64-darwin
build 199442657 was last successful at 2022-07-08 09:54:46 (status 1): prometheus-mikrotik-exporter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prometheus-mikrotik-exporter.x86_64-darwin
build 199337016 was last successful at 2022-07-08 09:54:50 (status 1): prometheus-aws-s3-exporter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prometheus-aws-s3-exporter.x86_64-darwin
build 199407705 was last successful at 2022-07-08 09:54:57 (status 1): go365.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/go365.x86_64-darwin
build 199370015 was last successful at 2022-07-08 09:54:58 (status 1): prometheus-modemmanager-exporter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prometheus-modemmanager-exporter.x86_64-darwin
build 199350293 was last successful at 2022-07-08 09:55:08 (status 1): gonic.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gonic.x86_64-darwin
build 199339891 was last successful at 2022-07-08 09:55:10 (status 1): go-license-detector.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/go-license-detector.x86_64-darwin
build 199359836 was last successful at 2022-07-08 09:55:12 (status 1): kubeprompt.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/kubeprompt.x86_64-darwin
build 199326469 was last successful at 2022-07-08 09:55:27 (status 1): kbst.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/kbst.x86_64-darwin
build 199430421 was last successful at 2022-07-08 09:55:38 (status 1): cargo-deb.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/cargo-deb.x86_64-linux
build 199444084 was last successful at 2022-07-08 09:55:39 (status 1): jwt-hack.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/jwt-hack.x86_64-darwin
build 199431495 was last successful at 2022-07-08 09:55:40 (status 1): hockeypuck.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/hockeypuck.x86_64-darwin
build 199397459 was last successful at 2022-07-08 09:55:51 (status 1): earlybird.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/earlybird.x86_64-darwin
build 199371059 was last successful at 2022-07-08 09:56:06 (status 1): urlhunter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/urlhunter.x86_64-darwin
build 199300622 was last successful at 2022-07-08 09:58:25 (status 1): urlhunter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/urlhunter.aarch64-darwin
build 199286317 was last successful at 2022-07-08 09:58:33 (status 1): zgrab2.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/zgrab2.aarch64-darwin
build 199294165 was last successful at 2022-07-08 09:58:34 (status 1): wally-cli.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/wally-cli.aarch64-darwin
build 199302206 was last successful at 2022-07-08 09:58:37 (status 1): guardian-agent.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/guardian-agent.aarch64-darwin
build 199311585 was last successful at 2022-07-08 09:58:40 (status 1): hockeypuck.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/hockeypuck.aarch64-darwin
build 199284789 was last successful at 2022-07-08 09:58:45 (status 1): gst.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gst.aarch64-darwin
build 199303709 was last successful at 2022-07-08 09:58:50 (status 1): oneshot.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/oneshot.aarch64-darwin
build 199294914 was last successful at 2022-07-08 09:58:53 (status 1): kubei.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/kubei.aarch64-darwin
build 199293290 was last successful at 2022-07-08 09:58:58 (status 1): prometheus-rtl_433-exporter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prometheus-rtl_433-exporter.aarch64-darwin
build 199287212 was last successful at 2022-07-08 09:58:59 (status 1): chopchop.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/chopchop.aarch64-darwin
build 199296220 was last successful at 2022-07-08 09:59:02 (status 1): earlybird.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/earlybird.aarch64-darwin
build 199302789 was last successful at 2022-07-08 09:59:02 (status 1): writefreely.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/writefreely.aarch64-darwin
build 199309537 was last successful at 2022-07-08 09:59:10 (status 1): ssh-chat.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/ssh-chat.aarch64-darwin
build 199311627 was last successful at 2022-07-08 09:59:12 (status 1): mdr.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/mdr.aarch64-darwin
build 199305728 was last successful at 2022-07-08 09:59:18 (status 1): lifecycled.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lifecycled.aarch64-darwin
build 199293971 was last successful at 2022-07-08 09:59:18 (status 1): prometheus-modemmanager-exporter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prometheus-modemmanager-exporter.aarch64-darwin
build 199294550 was last successful at 2022-07-08 09:59:21 (status 1): perkeep.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/perkeep.aarch64-darwin
build 199293084 was last successful at 2022-07-08 09:59:24 (status 1): stabber.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/stabber.aarch64-darwin
build 199317415 was last successful at 2022-07-08 09:59:33 (status 1): jwt-hack.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/jwt-hack.aarch64-darwin
build 199283030 was last successful at 2022-07-08 09:59:36 (status 1): cloudbrute.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cloudbrute.aarch64-darwin
build 199308160 was last successful at 2022-07-08 09:59:37 (status 1): ultralist.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/ultralist.aarch64-darwin
build 199312570 was last successful at 2022-07-08 09:59:41 (status 1): awsrm.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/awsrm.aarch64-darwin
build 199298515 was last successful at 2022-07-08 09:59:45 (status 1): prow.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prow.aarch64-darwin
build 199310620 was last successful at 2022-07-08 09:59:47 (status 1): go365.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/go365.aarch64-darwin
build 199318141 was last successful at 2022-07-08 09:59:49 (status 1): webhook.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/webhook.aarch64-darwin
build 199302943 was last successful at 2022-07-08 09:59:55 (status 1): brig.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/brig.aarch64-darwin
build 199286420 was last successful at 2022-07-08 09:59:55 (status 1): kube-prompt.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/kube-prompt.aarch64-darwin
build 199307160 was last successful at 2022-07-08 10:00:02 (status 1): dcrd.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/dcrd.aarch64-darwin
build 199300041 was last successful at 2022-07-08 10:00:03 (status 1): gsctl.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gsctl.aarch64-darwin
build 199304901 was last successful at 2022-07-08 10:00:04 (status 1): umoci.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/umoci.aarch64-darwin
build 199295751 was last successful at 2022-07-08 10:00:06 (status 1): git-subtrac.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/git-subtrac.aarch64-darwin
build 199307867 was last successful at 2022-07-08 10:00:12 (status 1): mynewt-newt.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/mynewt-newt.aarch64-darwin
build 199295066 was last successful at 2022-07-08 10:00:14 (status 1): honeytrap.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/honeytrap.aarch64-darwin
build 199303683 was last successful at 2022-07-08 10:00:17 (status 1): terraform-lsp.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/terraform-lsp.aarch64-darwin
build 199300396 was last successful at 2022-07-08 10:00:28 (status 1): yubihsm-connector.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/yubihsm-connector.aarch64-darwin
build 199307780 was last successful at 2022-07-08 10:00:29 (status 1): sammler.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/sammler.aarch64-darwin
build 199314683 was last successful at 2022-07-08 10:00:34 (status 1): kbst.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/kbst.aarch64-darwin
build 199315207 was last successful at 2022-07-08 10:00:40 (status 1): uroboros.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/uroboros.aarch64-darwin
build 199289665 was last successful at 2022-07-08 10:00:42 (status 1): meme-image-generator.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/meme-image-generator.aarch64-darwin
build 199308953 was last successful at 2022-07-08 10:00:42 (status 1): prometheus-mikrotik-exporter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prometheus-mikrotik-exporter.aarch64-darwin
build 199318129 was last successful at 2022-07-08 10:00:43 (status 1): kail.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/kail.aarch64-darwin
build 199295026 was last successful at 2022-07-08 10:00:48 (status 1): kubeprompt.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/kubeprompt.aarch64-darwin
build 199284430 was last successful at 2022-07-08 10:00:49 (status 1): gitjacker.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gitjacker.aarch64-darwin
build 199284552 was last successful at 2022-07-08 10:00:53 (status 1): lokalise2-cli.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lokalise2-cli.aarch64-darwin
build 199299971 was last successful at 2022-07-08 10:01:02 (status 1): pgcenter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/pgcenter.aarch64-darwin
build 199312330 was last successful at 2022-07-08 10:01:02 (status 1): prometheus-jitsi-exporter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prometheus-jitsi-exporter.aarch64-darwin
build 199308262 was last successful at 2022-07-08 10:01:05 (status 1): cayley.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cayley.aarch64-darwin
build 199319399 was last successful at 2022-07-08 10:01:06 (status 1): dcrwallet.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/dcrwallet.aarch64-darwin
build 199294503 was last successful at 2022-07-08 10:01:08 (status 1): webwormhole.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/webwormhole.aarch64-darwin
build 199302970 was last successful at 2022-07-08 10:01:10 (status 1): awsls.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/awsls.aarch64-darwin
build 199311315 was last successful at 2022-07-08 10:01:13 (status 1): nginx-sso.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/nginx-sso.aarch64-darwin
build 199303230 was last successful at 2022-07-08 10:01:13 (status 1): prometheus-aws-s3-exporter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prometheus-aws-s3-exporter.aarch64-darwin
build 199319178 was last successful at 2022-07-08 10:01:14 (status 1): prometheus-lnd-exporter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prometheus-lnd-exporter.aarch64-darwin
build 199290731 was last successful at 2022-07-08 10:01:15 (status 1): go-license-detector.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/go-license-detector.aarch64-darwin
build 199282392 was last successful at 2022-07-08 10:01:24 (status 1): awsweeper.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/awsweeper.aarch64-darwin
build 199306660 was last successful at 2022-07-08 10:01:30 (status 1): cameradar.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cameradar.aarch64-darwin
build 199296769 was last successful at 2022-07-08 10:01:34 (status 1): pixiecore.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/pixiecore.aarch64-darwin
build 199301316 was last successful at 2022-07-08 10:01:34 (status 1): ssmsh.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/ssmsh.aarch64-darwin
build 199292961 was last successful at 2022-07-08 10:01:35 (status 1): dosbox.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/dosbox.aarch64-darwin
build 199297884 was last successful at 2022-07-08 10:01:41 (status 1): dave.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/dave.aarch64-darwin
build 199287176 was last successful at 2022-07-08 10:01:45 (status 1): reg.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/reg.aarch64-darwin
build 199308214 was last successful at 2022-07-08 10:01:45 (status 1): shopify-themekit.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/shopify-themekit.aarch64-darwin
build 199291930 was last successful at 2022-07-08 10:01:48 (status 1): devd.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/devd.aarch64-darwin
build 199290406 was last successful at 2022-07-08 10:01:50 (status 1): cli53.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cli53.aarch64-darwin
build 199313918 was last successful at 2022-07-08 10:02:03 (status 1): go-libp2p-daemon.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/go-libp2p-daemon.aarch64-darwin
build 199299667 was last successful at 2022-07-08 10:02:04 (status 1): prometheus-collectd-exporter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prometheus-collectd-exporter.aarch64-darwin
build 199301675 was last successful at 2022-07-08 10:02:05 (status 1): goflow.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/goflow.aarch64-darwin
build 199316505 was last successful at 2022-07-08 10:02:05 (status 1): packet-sd.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/packet-sd.aarch64-darwin
build 199307258 was last successful at 2022-07-08 10:02:06 (status 1): podgrab.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/podgrab.aarch64-darwin
build 199289655 was last successful at 2022-07-08 10:02:09 (status 1): img-cat.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/img-cat.aarch64-darwin
build 199306684 was last successful at 2022-07-08 10:02:13 (status 1): gosh.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gosh.aarch64-darwin
build 199322200 was last successful at 2022-07-19 20:10:46 (status 1): jellyfin-web.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/jellyfin-web.x86_64-darwin
build 199108654 was last successful at 2022-07-19 20:19:13 (status 1): veusz.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/veusz.x86_64-linux
build 199384439 was last successful at 2022-07-19 20:23:37 (status 1): vscode-extensions.vadimcn.vscode-lldb.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/vscode-extensions.vadimcn.vscode-lldb.x86_64-darwin
build 199108997 was last successful at 2022-07-19 20:23:56 (status 1): veusz.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/veusz.aarch64-linux
build 199391435 was last successful at 2022-07-19 20:25:15 (status 1): bs-platform.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/bs-platform.x86_64-darwin
build 199317923 was last successful at 2022-07-20 04:43:57 (status 1): jellyfin-web.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/jellyfin-web.aarch64-darwin
build 199991333 was last successful at 2022-07-20 04:44:43 (status 1): plausible.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/plausible.aarch64-darwin
build 199313893 was last successful at 2022-07-20 04:45:13 (status 1): vscode-extensions.vadimcn.vscode-lldb.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/vscode-extensions.vadimcn.vscode-lldb.aarch64-darwin
build 199328853 was last successful at 2022-07-27 22:34:14 (status 1): py-spy.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/py-spy.x86_64-darwin
build 199327422 was last successful at 2022-07-27 22:35:12 (status 1): mcrl2.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/mcrl2.aarch64-linux
build 199351115 was last successful at 2022-07-27 22:36:11 (status 1): polkadot.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/polkadot.x86_64-darwin
build 199349208 was last successful at 2022-07-27 22:36:49 (status 1): nsis.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/nsis.x86_64-darwin
build 199373249 was last successful at 2022-07-27 22:39:21 (status 1): in-formant.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/in-formant.x86_64-linux
build 199369323 was last successful at 2022-07-27 22:40:01 (status 1): azure-storage-azcopy.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/azure-storage-azcopy.aarch64-linux
build 199385751 was last successful at 2022-07-27 22:49:36 (status 1): lv2lint.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/lv2lint.x86_64-darwin
build 199309211 was last successful at 2022-07-27 22:54:33 (status 1): polkadot.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/polkadot.aarch64-darwin
build 199291285 was last successful at 2022-07-27 22:56:26 (status 1): py-spy.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/py-spy.aarch64-darwin
build 199289267 was last successful at 2022-07-27 22:57:08 (status 1): lv2lint.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lv2lint.aarch64-darwin
build 199427356 was last successful at 2022-08-03 10:19:30 (status 1): ameba.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ameba.aarch64-linux
build 199341630 was last successful at 2022-08-03 10:20:22 (status 1): tensorflow-lite.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tensorflow-lite.aarch64-linux
build 199443597 was last successful at 2022-08-03 10:23:57 (status 1): libfilezilla.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/libfilezilla.x86_64-darwin
build 199438741 was last successful at 2022-08-03 10:24:50 (status 1): haven-cli.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/haven-cli.x86_64-darwin
build 199357008 was last successful at 2022-08-03 10:27:06 (status 1): ameba.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ameba.x86_64-linux
build 199349212 was last successful at 2022-08-03 10:27:10 (status 1): snd.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/snd.x86_64-darwin
build 199432271 was last successful at 2022-08-03 10:28:57 (status 1): tensorflow-lite.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tensorflow-lite.x86_64-linux
build 199429361 was last successful at 2022-08-04 02:55:05 (status 1): vtk_9_withQt5.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/vtk_9_withQt5.x86_64-darwin
build 199288081 was last successful at 2022-08-04 04:27:22 (status 1): vtk_9_withQt5.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/vtk_9_withQt5.aarch64-darwin
build 199374315 was last successful at 2022-08-13 01:35:51 (status 1): monero-cli.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/monero-cli.x86_64-darwin
build 198985337 was last successful at 2022-08-13 09:53:35 (status 1): folly.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/folly.aarch64-linux
build 199393761 was last successful at 2022-08-16 10:51:20 (status 1): llpp.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/llpp.aarch64-linux
build 199434336 was last successful at 2022-08-16 10:53:02 (status 1): tickrs.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/tickrs.x86_64-darwin
build 199406200 was last successful at 2022-08-16 10:56:19 (status 1): bazel-watcher.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/bazel-watcher.x86_64-darwin
build 199423011 was last successful at 2022-08-16 10:58:22 (status 1): ttfautohint.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/ttfautohint.x86_64-darwin
build 199426076 was last successful at 2022-08-16 10:59:05 (status 1): bpkg.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/bpkg.x86_64-linux
build 199440815 was last successful at 2022-08-16 11:00:08 (status 1): llpp.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/llpp.x86_64-linux
build 199344511 was last successful at 2022-08-16 11:03:04 (status 1): bpkg.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/bpkg.aarch64-linux
build 199292976 was last successful at 2022-08-16 14:20:00 (status 1): minixml.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/minixml.aarch64-darwin
build 199317221 was last successful at 2022-08-16 14:22:30 (status 1): tickrs.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/tickrs.aarch64-darwin
build 199394969 was last successful at 2022-08-17 03:30:44 (status 1): spotify-qt.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/spotify-qt.x86_64-darwin
build 199991325 was last successful at 2022-08-24 20:56:15 (status 1): obb.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/obb.aarch64-darwin
build 199309965 was last successful at 2022-08-24 20:58:55 (status 1): gawkextlib.haru.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gawkextlib.haru.aarch64-darwin
build 199333272 was last successful at 2022-08-25 01:30:00 (status 1): snapraid.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/snapraid.x86_64-darwin
build 199442998 was last successful at 2022-08-25 01:31:12 (status 1): sbcl_2_1_10.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/sbcl_2_1_10.x86_64-darwin
build 199434026 was last successful at 2022-08-25 01:31:22 (status 1): gawkextlib.haru.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gawkextlib.haru.x86_64-darwin
build 199326910 was last successful at 2022-08-25 01:31:30 (status 1): pypy.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pypy.x86_64-darwin
build 199428766 was last successful at 2022-08-25 01:32:36 (status 1): lldb_5.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/lldb_5.x86_64-darwin
build 199425644 was last successful at 2022-08-25 01:32:49 (status 1): chuck.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/chuck.x86_64-darwin
build 199376195 was last successful at 2022-08-25 01:33:01 (status 1): hyp2mat.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hyp2mat.x86_64-linux
build 199415357 was last successful at 2022-08-25 01:33:36 (status 1): wyvern.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/wyvern.x86_64-linux
build 199444276 was last successful at 2022-08-25 01:33:45 (status 1): darwin.dtrace.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/darwin.dtrace.x86_64-darwin
build 199408055 was last successful at 2022-08-25 01:33:55 (status 1): minixml.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/minixml.x86_64-darwin
build 199418106 was last successful at 2022-08-25 01:34:02 (status 1): hyp2mat.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hyp2mat.aarch64-linux
build 199408957 was last successful at 2022-08-25 01:34:06 (status 1): sbcl_2_0_9.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/sbcl_2_0_9.x86_64-darwin
build 199402555 was last successful at 2022-08-25 01:35:28 (status 1): lldb_6.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/lldb_6.x86_64-darwin
build 199407761 was last successful at 2022-08-25 01:35:40 (status 1): loudmouth.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/loudmouth.x86_64-darwin
build 199449020 was last successful at 2022-08-25 01:37:52 (status 1): sbcl_2_2_4.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/sbcl_2_2_4.x86_64-darwin
build 199359705 was last successful at 2022-08-25 01:38:16 (status 1): pypy27.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pypy27.x86_64-darwin
build 198999873 was last successful at 2022-08-25 01:38:26 (status 1): obb.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/obb.x86_64-darwin
build 199321158 was last successful at 2022-08-25 01:38:58 (status 1): pypy3.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pypy3.x86_64-darwin
build 199399486 was last successful at 2022-08-25 01:39:44 (status 1): lldb_7.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/lldb_7.x86_64-darwin
build 199394785 was last successful at 2022-08-25 01:40:14 (status 1): pypy37.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pypy37.x86_64-darwin
build 199416232 was last successful at 2022-08-25 01:41:29 (status 1): pypy38.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pypy38.x86_64-darwin
build 199399446 was last successful at 2022-08-25 01:41:45 (status 1): datadog-agent.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/datadog-agent.x86_64-darwin
build 199370711 was last successful at 2022-08-25 01:42:07 (status 1): pypy2.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pypy2.x86_64-darwin
build 199310960 was last successful at 2022-08-25 09:02:35 (status 1): pgpool.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/pgpool.aarch64-darwin
build 199348971 was last successful at 2022-08-25 09:55:00 (status 1): pgpool.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/pgpool.x86_64-darwin
build 199364183 was last successful at 2022-08-25 18:14:06 (status 1): librepo.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/librepo.x86_64-darwin
build 199317824 was last successful at 2022-08-25 21:28:29 (status 1): librepo.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/librepo.aarch64-darwin
build 199409248 was last successful at 2022-09-02 07:54:08 (status 1): gawkextlib.haru.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gawkextlib.haru.x86_64-linux
build 199420762 was last successful at 2022-09-02 07:55:25 (status 1): moonlight-embedded.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/moonlight-embedded.x86_64-linux
build 199325246 was last successful at 2022-09-02 07:56:42 (status 1): gawkextlib.haru.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gawkextlib.haru.aarch64-linux
build 199388045 was last successful at 2022-09-02 07:59:58 (status 1): particl-core.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/particl-core.x86_64-linux
build 199365066 was last successful at 2022-09-02 16:13:35 (status 1): rippled.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/rippled.x86_64-linux
build 199418248 was last successful at 2022-09-08 20:45:10 (status 1): spacegun.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/spacegun.x86_64-linux
build 199369037 was last successful at 2022-09-09 23:34:57 (status 1): spacegun.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/spacegun.aarch64-linux
build 199379540 was last successful at 2022-09-09 23:39:30 (status 1): moonlight-embedded.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/moonlight-embedded.aarch64-linux
build 199378978 was last successful at 2022-09-09 23:39:40 (status 1): wyvern.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/wyvern.aarch64-linux
build 199424406 was last successful at 2022-09-12 01:06:49 (status 1): trafficserver.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/trafficserver.aarch64-linux
build 199355355 was last successful at 2022-09-12 01:07:33 (status 1): trafficserver.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/trafficserver.x86_64-darwin
build 199335488 was last successful at 2022-09-12 01:10:52 (status 1): trafficserver.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/trafficserver.x86_64-linux
build 199315382 was last successful at 2022-09-12 06:51:30 (status 1): trafficserver.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/trafficserver.aarch64-darwin
build 199293839 was last successful at 2022-09-12 19:43:21 (status 1): gensio.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gensio.aarch64-darwin
build 199297406 was last successful at 2022-09-12 19:45:55 (status 1): dcmtk.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/dcmtk.aarch64-darwin
build 199337583 was last successful at 2022-09-13 02:06:47 (status 1): sbcl_2_1_9.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/sbcl_2_1_9.x86_64-darwin
build 199429379 was last successful at 2022-09-13 02:09:53 (status 1): dcmtk.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/dcmtk.x86_64-linux
build 199410735 was last successful at 2022-09-13 02:15:33 (status 1): trealla.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/trealla.x86_64-darwin
build 199324264 was last successful at 2022-09-13 02:15:59 (status 1): sozu.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/sozu.x86_64-darwin
build 199406652 was last successful at 2022-09-13 02:17:27 (status 1): dcmtk.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/dcmtk.x86_64-darwin
build 199446715 was last successful at 2022-09-13 02:18:47 (status 1): gensio.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gensio.x86_64-darwin
build 199435147 was last successful at 2022-09-13 02:19:30 (status 1): fasmg.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/fasmg.x86_64-darwin
build 199434042 was last successful at 2022-09-13 02:20:51 (status 1): libxc.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/libxc.x86_64-darwin
build 199433878 was last successful at 2022-09-13 02:21:02 (status 1): timeline.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/timeline.x86_64-darwin
build 199380701 was last successful at 2022-09-13 02:21:32 (status 1): angle-grinder.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/angle-grinder.x86_64-darwin
build 199381196 was last successful at 2022-09-13 02:23:13 (status 1): dcmtk.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/dcmtk.aarch64-linux
build 199350974 was last successful at 2022-09-16 21:15:18 (status 1): eventstore.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/eventstore.x86_64-darwin
build 199314179 was last successful at 2022-09-17 11:02:49 (status 1): macchina.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/macchina.aarch64-darwin
build 199415834 was last successful at 2022-09-17 14:58:45 (status 1): macchina.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/macchina.x86_64-darwin
build 199410382 was last successful at 2022-09-18 11:06:35 (status 1): dxx-rebirth.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/dxx-rebirth.aarch64-linux
build 199363993 was last successful at 2022-09-25 09:00:23 (status 1): timeline.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/timeline.aarch64-linux
build 199417193 was last successful at 2022-09-25 09:00:23 (status 1): timeline.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/timeline.x86_64-linux
build 199368550 was last successful at 2022-09-29 09:42:17 (status 1): rusty-psn-gui.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/rusty-psn-gui.x86_64-linux
build 199362360 was last successful at 2022-09-29 09:44:12 (status 1): dot-http.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/dot-http.aarch64-linux
build 199385092 was last successful at 2022-09-29 09:45:34 (status 1): quakespasm.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/quakespasm.x86_64-darwin
build 199350786 was last successful at 2022-09-29 09:45:54 (status 1): gotop.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gotop.x86_64-darwin
build 199352692 was last successful at 2022-09-29 09:46:05 (status 1): dot-http.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/dot-http.x86_64-linux
build 199441824 was last successful at 2022-09-29 09:46:24 (status 1): hydra-cli.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hydra-cli.aarch64-linux
build 199393830 was last successful at 2022-09-29 09:50:39 (status 1): habitat.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/habitat.x86_64-linux
build 199439309 was last successful at 2022-09-29 09:51:57 (status 1): dot-http.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/dot-http.x86_64-darwin
build 199444672 was last successful at 2022-09-29 09:55:15 (status 1): hydra-cli.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/hydra-cli.x86_64-darwin
build 199356060 was last successful at 2022-09-29 09:57:09 (status 1): shogun.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/shogun.x86_64-linux
build 199339644 was last successful at 2022-09-29 09:59:08 (status 1): hydra-cli.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hydra-cli.x86_64-linux
build 199295947 was last successful at 2022-09-29 22:09:33 (status 1): dot-http.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/dot-http.aarch64-darwin
build 199298542 was last successful at 2022-09-29 22:10:38 (status 1): hydra-cli.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/hydra-cli.aarch64-darwin
build 199304765 was last successful at 2022-09-29 22:11:44 (status 1): gotop.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gotop.aarch64-darwin
build 199315827 was last successful at 2022-10-11 02:14:58 (status 1): base16-builder.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/base16-builder.aarch64-darwin
build 199283235 was last successful at 2022-10-11 02:15:33 (status 1): storrent.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/storrent.aarch64-darwin
build 199330504 was last successful at 2022-10-11 04:02:46 (status 1): storrent.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/storrent.x86_64-darwin
build 199335272 was last successful at 2022-10-11 04:03:26 (status 1): silicon.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/silicon.aarch64-linux
build 199443226 was last successful at 2022-10-11 04:04:54 (status 1): stumpwm.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/stumpwm.x86_64-linux
build 199363439 was last successful at 2022-10-11 04:09:11 (status 1): rnnoise-plugin.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/rnnoise-plugin.x86_64-darwin
build 199428826 was last successful at 2022-10-11 04:13:12 (status 1): sigal.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/sigal.aarch64-linux
build 199430763 was last successful at 2022-10-11 04:14:47 (status 1): pidgin-sipe.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/pidgin-sipe.aarch64-linux
build 199330483 was last successful at 2022-10-11 04:15:50 (status 1): pidgin-sipe.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/pidgin-sipe.x86_64-linux
build 199355421 was last successful at 2022-10-11 20:55:55 (status 1): gnome.ghex.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gnome.ghex.x86_64-darwin
build 199283604 was last successful at 2022-10-12 02:22:23 (status 1): gnome.ghex.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gnome.ghex.aarch64-darwin
build 199289183 was last successful at 2022-10-13 14:34:44 (status 1): welle-io.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/welle-io.aarch64-darwin
build 199329609 was last successful at 2022-10-13 14:56:12 (status 1): welle-io.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/welle-io.x86_64-darwin
build 199334136 was last successful at 2022-10-13 14:56:38 (status 1): mx-puppet-discord.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/mx-puppet-discord.x86_64-darwin
build 199348640 was last successful at 2022-10-13 14:56:55 (status 1): libsForQt512.qcoro.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/libsForQt512.qcoro.x86_64-linux
build 199423192 was last successful at 2022-10-13 14:57:47 (status 1): bedup.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/bedup.aarch64-linux
build 199438420 was last successful at 2022-10-13 14:59:26 (status 1): bedup.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/bedup.x86_64-linux
build 199322257 was last successful at 2022-10-13 15:00:18 (status 1): gnustep.projectcenter.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gnustep.projectcenter.x86_64-linux
build 199335720 was last successful at 2022-10-13 15:03:20 (status 1): gnustep.projectcenter.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gnustep.projectcenter.aarch64-linux
build 199374328 was last successful at 2022-10-13 15:03:57 (status 1): v8_8_x.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/v8_8_x.x86_64-darwin
build 199323351 was last successful at 2022-10-13 15:04:53 (status 1): ananicy-cpp.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ananicy-cpp.aarch64-linux
build 199323409 was last successful at 2022-10-13 15:06:37 (status 1): v8.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/v8.x86_64-darwin
build 199360020 was last successful at 2022-10-18 23:12:42 (status 1): joplin.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/joplin.x86_64-darwin
build 199839301 was last successful at 2022-10-19 03:42:25 (status 1): joplin.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/joplin.aarch64-darwin
build 199764942 was last successful at 2022-10-20 16:01:36 (status 1): openvscode-server.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/openvscode-server.aarch64-darwin
build 199097259 was last successful at 2022-10-20 16:35:01 (status 1): openvscode-server.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/openvscode-server.x86_64-darwin
build 199382834 was last successful at 2022-10-21 00:45:22 (status 1): dune-release.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/dune-release.x86_64-darwin
build 199293610 was last successful at 2022-10-22 16:20:11 (status 1): guile-sdl2.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/guile-sdl2.aarch64-darwin
build 199369341 was last successful at 2022-10-22 18:25:53 (status 1): snarkos.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/snarkos.x86_64-darwin
build 199442954 was last successful at 2022-10-22 18:27:36 (status 1): pdftoipe.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/pdftoipe.x86_64-linux
build 199433305 was last successful at 2022-10-22 18:33:06 (status 1): percona-xtrabackup.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/percona-xtrabackup.aarch64-linux
build 199390973 was last successful at 2022-10-22 18:33:16 (status 1): percona-xtrabackup_8_0.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/percona-xtrabackup_8_0.aarch64-linux
build 199406641 was last successful at 2022-10-22 18:38:41 (status 1): guile-sdl2.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/guile-sdl2.x86_64-darwin
build 199447333 was last successful at 2022-10-25 04:29:19 (status 1): ncnn.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ncnn.x86_64-linux
build 199398924 was last successful at 2022-11-02 20:48:26 (status 1): reproxy.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/reproxy.x86_64-darwin
build 199329676 was last successful at 2022-11-02 20:49:54 (status 1): lightning.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/lightning.x86_64-darwin
build 199367703 was last successful at 2022-11-02 20:50:52 (status 1): sbcl_2_1_11.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/sbcl_2_1_11.x86_64-darwin
build 199418600 was last successful at 2022-11-02 20:51:44 (status 1): linuxkit.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/linuxkit.x86_64-darwin
build 199318495 was last successful at 2022-11-02 21:45:37 (status 1): linuxkit.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/linuxkit.aarch64-darwin
build 199315217 was last successful at 2022-11-02 21:46:48 (status 1): snarkos.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/snarkos.aarch64-darwin
build 199332272 was last successful at 2022-11-09 22:30:08 (status 1): rpm-ostree.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/rpm-ostree.aarch64-linux
build 199362591 was last successful at 2022-11-09 22:33:36 (status 1): rpm-ostree.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/rpm-ostree.x86_64-linux
build 199003947 was last successful at 2022-11-10 14:24:22 (status 1): sony-headphones-client.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/sony-headphones-client.aarch64-linux
build 199442833 was last successful at 2022-11-10 14:25:23 (status 1): xfitter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/xfitter.x86_64-darwin
build 199389480 was last successful at 2022-11-10 14:26:56 (status 1): hepmc3.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hepmc3.x86_64-linux
build 199428842 was last successful at 2022-11-10 14:28:51 (status 1): superTuxKart.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/superTuxKart.x86_64-darwin
build 198985636 was last successful at 2022-11-10 14:29:12 (status 1): cargo-raze.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/cargo-raze.x86_64-darwin
build 199429436 was last successful at 2022-11-10 14:31:45 (status 1): eduke32.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/eduke32.x86_64-darwin
build 199364316 was last successful at 2022-11-10 14:34:24 (status 1): hepmc3.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/hepmc3.x86_64-darwin
build 199291553 was last successful at 2022-11-10 21:05:26 (status 1): cargo-raze.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cargo-raze.aarch64-darwin
build 200103255 was last successful at 2022-11-10 21:06:36 (status 1): stog.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/stog.aarch64-darwin
build 199294778 was last successful at 2022-11-10 21:07:04 (status 1): eduke32.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/eduke32.aarch64-darwin
build 200011596 was last successful at 2022-11-10 21:07:23 (status 1): xfitter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/xfitter.aarch64-darwin
build 199331598 was last successful at 2022-11-11 15:24:03 (status 1): gphotos-sync.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/gphotos-sync.x86_64-darwin
build 199287585 was last successful at 2022-11-12 22:35:17 (status 1): virt-manager.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/virt-manager.aarch64-darwin
build 198984699 was last successful at 2022-11-13 17:27:50 (status 1): t-rex.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/t-rex.x86_64-darwin
build 198985202 was last successful at 2022-11-13 17:28:57 (status 1): t-rex.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/t-rex.x86_64-linux
build 198985789 was last successful at 2022-11-13 17:31:40 (status 1): t-rex.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/t-rex.aarch64-linux
build 200011728 was last successful at 2022-11-13 23:13:33 (status 1): t-rex.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/t-rex.aarch64-darwin
build 200099015 was last successful at 2022-11-20 12:29:24 (status 1): tippecanoe.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/tippecanoe.x86_64-linux
build 200061954 was last successful at 2022-11-21 16:30:58 (status 1): bzflag.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bzflag.aarch64-darwin
build 200011592 was last successful at 2022-11-21 16:31:27 (status 1): worldengine-cli.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/worldengine-cli.aarch64-darwin
build 200073195 was last successful at 2022-11-21 16:32:11 (status 1): maigret.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/maigret.aarch64-darwin
build 199735076 was last successful at 2022-11-21 17:03:18 (status 1): gns3-gui.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gns3-gui.aarch64-linux
build 200104527 was last successful at 2022-11-21 17:03:20 (status 1): vlang.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/vlang.x86_64-darwin
build 200097461 was last successful at 2022-11-21 17:05:37 (status 1): mbed-cli.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/mbed-cli.x86_64-darwin
build 200334057 was last successful at 2022-11-21 17:05:40 (status 1): lightningcss.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/lightningcss.x86_64-darwin
build 200347729 was last successful at 2022-11-21 17:06:15 (status 1): git-credential-keepassxc.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/git-credential-keepassxc.x86_64-darwin
build 200061018 was last successful at 2022-11-21 17:07:14 (status 1): kops_1_25.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/kops_1_25.x86_64-darwin
build 199735136 was last successful at 2022-11-21 17:07:30 (status 1): gns3-server.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gns3-server.aarch64-linux
build 199735232 was last successful at 2022-11-21 17:08:42 (status 1): gns3-server.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gns3-server.x86_64-linux
build 200061166 was last successful at 2022-11-21 17:09:02 (status 1): dendrite.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/dendrite.x86_64-darwin
build 200073707 was last successful at 2022-11-21 17:09:47 (status 1): apkeep.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/apkeep.aarch64-linux
build 199773576 was last successful at 2022-11-21 17:10:43 (status 1): worldengine-cli.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/worldengine-cli.x86_64-darwin
build 199735265 was last successful at 2022-11-21 17:11:05 (status 1): gns3-gui.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/gns3-gui.x86_64-linux
build 200321616 was last successful at 2022-11-21 17:11:09 (status 1): utsushi.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/utsushi.x86_64-linux
build 200061298 was last successful at 2022-11-21 17:11:56 (status 1): kops.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/kops.x86_64-darwin
build 199000852 was last successful at 2022-11-21 17:13:16 (status 1): hatch.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hatch.aarch64-linux
build 200103906 was last successful at 2022-11-21 17:13:40 (status 1): bazel_5.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/bazel_5.x86_64-darwin
build 199987077 was last successful at 2022-11-21 17:14:01 (status 1): linkchecker.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/linkchecker.x86_64-darwin
build 199001004 was last successful at 2022-11-21 17:14:14 (status 1): hatch.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hatch.x86_64-linux
build 200322738 was last successful at 2022-11-21 17:15:31 (status 1): utsushi.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/utsushi.aarch64-linux
build 200103930 was last successful at 2022-11-21 17:18:09 (status 1): goawk.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/goawk.x86_64-darwin
build 199773929 was last successful at 2022-11-23 22:21:12 (status 1): libtensorflow.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/libtensorflow.x86_64-linux
build 199366195 was last successful at 2022-11-24 06:40:12 (status 1): csdr.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/csdr.aarch64-linux
build 199105088 was last successful at 2022-11-25 16:04:41 (status 1): grafana.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/grafana.x86_64-darwin
build 199290312 was last successful at 2022-11-25 17:24:10 (status 1): elements.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/elements.aarch64-darwin
build 199283156 was last successful at 2022-11-25 17:25:13 (status 1): bitcoind.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bitcoind.aarch64-darwin
build 199290054 was last successful at 2022-11-25 17:25:15 (status 1): bitcoind-knots.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bitcoind-knots.aarch64-darwin
build 199287376 was last successful at 2022-11-25 17:25:35 (status 1): prometheus-keylight-exporter.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/prometheus-keylight-exporter.aarch64-darwin
build 199297382 was last successful at 2022-11-25 17:25:39 (status 1): bitcoin.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bitcoin.aarch64-darwin
build 199370821 was last successful at 2022-11-26 00:14:50 (status 1): prometheus-keylight-exporter.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/prometheus-keylight-exporter.x86_64-darwin
build 199385597 was last successful at 2022-11-26 00:15:04 (status 1): erlang_odbc_javac.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/erlang_odbc_javac.x86_64-darwin
build 199446615 was last successful at 2022-11-26 00:15:39 (status 1): erlang.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/erlang.x86_64-darwin
build 199402807 was last successful at 2022-11-26 00:15:44 (status 1): erlang_javac.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/erlang_javac.x86_64-darwin
build 199331287 was last successful at 2022-11-26 00:16:47 (status 1): erlangR24.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/erlangR24.x86_64-darwin
build 199323630 was last successful at 2022-11-26 00:18:43 (status 1): ananicy-cpp.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ananicy-cpp.x86_64-linux
build 199360169 was last successful at 2022-11-26 00:19:13 (status 1): erlang_nox.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/erlang_nox.x86_64-darwin
build 199350835 was last successful at 2022-11-26 00:21:52 (status 1): erlang_odbc.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/erlang_odbc.x86_64-darwin
build 199409858 was last successful at 2022-11-26 00:22:23 (status 1): erlangR25.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/erlangR25.x86_64-darwin
build 199108854 was last successful at 2022-11-26 00:22:33 (status 1): anki.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/anki.aarch64-linux
build 199298374 was last successful at 2022-11-26 05:29:49 (status 1): nixVersions.stable.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/nixVersions.stable.aarch64-darwin
build 199296171 was last successful at 2022-11-26 05:30:41 (status 1): nixStatic.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/nixStatic.aarch64-darwin
build 199295736 was last successful at 2022-11-26 05:31:25 (status 1): aspino.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/aspino.aarch64-darwin
build 200324153 was last successful at 2022-11-26 08:39:04 (status 1): mopidy-local.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/mopidy-local.aarch64-linux
build 200324203 was last successful at 2022-11-26 08:39:19 (status 1): mopidy-local.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/mopidy-local.x86_64-linux
build 199361431 was last successful at 2022-11-26 16:53:10 (status 1): httping.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/httping.x86_64-darwin
build 199282757 was last successful at 2022-11-26 17:34:06 (status 1): httping.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/httping.aarch64-darwin
build 199394241 was last successful at 2022-11-27 01:10:22 (status 1): asc.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/asc.aarch64-linux
build 199416316 was last successful at 2022-11-27 01:14:34 (status 1): asc.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/asc.x86_64-linux
build 198985531 was last successful at 2022-11-27 17:41:14 (status 1): ansible-later.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/ansible-later.x86_64-darwin
build 199401526 was last successful at 2022-11-28 02:19:03 (status 1): piston-cli.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/piston-cli.x86_64-linux
build 199439823 was last successful at 2022-11-28 02:19:43 (status 1): piston-cli.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/piston-cli.aarch64-linux
build 199399168 was last successful at 2022-11-28 02:21:16 (status 1): hotpatch.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/hotpatch.x86_64-linux
build 199806149 was last successful at 2022-11-28 05:55:58 (status 1): streamlit.aarch64-darwin, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/streamlit.aarch64-darwin
build 199409138 was last successful at 2022-11-28 19:47:40 (status 1): rlaunch.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/rlaunch.aarch64-linux
build 198985585 was last successful at 2022-11-29 04:16:56 (status 1): blender.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/blender.x86_64-darwin
build 198985456 was last successful at 2022-11-29 20:46:03 (status 1): snabb.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/snabb.x86_64-linux
build 200104826 was last successful at 2022-11-29 20:48:41 (status 1): sameboy.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/sameboy.x86_64-linux
build 200104372 was last successful at 2022-11-29 20:51:46 (status 1): sameboy.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/sameboy.aarch64-linux
build 200007540 was last successful at 2022-11-30 05:10:28 (status 1): nixVersions.nix_2_3.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/nixVersions.nix_2_3.x86_64-darwin
build 198985357 was last successful at 2022-11-30 13:25:42 (status 1): ansible-later.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ansible-later.x86_64-linux
build 198984893 was last successful at 2022-11-30 13:29:55 (status 1): ansible-later.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/ansible-later.aarch64-linux
build 199336996 was last successful at 2022-11-30 21:40:59 (status 1): wasmer.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/wasmer.aarch64-linux
build 199331123 was last successful at 2022-11-30 21:45:00 (status 1): wapm-cli.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/wapm-cli.x86_64-linux
build 199331481 was last successful at 2022-11-30 21:49:08 (status 1): wapm-cli.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/wapm-cli.aarch64-linux
build 200102525 was last successful at 2022-11-30 21:49:48 (status 1): mercury.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/mercury.x86_64-linux
build 199109355 was last successful at 2022-12-01 06:08:12 (status 1): anki.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/anki.x86_64-linux
build 198985079 was last successful at 2022-12-01 06:08:16 (status 1): qimgv.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/qimgv.x86_64-linux
build 198985401 was last successful at 2022-12-01 06:13:05 (status 1): qimgv.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/qimgv.aarch64-linux
build 199002244 was last successful at 2022-12-01 06:15:29 (status 1): minitube.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/minitube.aarch64-linux
build 199003576 was last successful at 2022-12-01 06:17:37 (status 1): minitube.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/minitube.x86_64-linux
build 199105392 was last successful at 2022-12-01 14:27:31 (status 1): streamlit.aarch64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/streamlit.aarch64-linux
build 199105932 was last successful at 2022-12-01 14:28:31 (status 1): streamlit.x86_64-darwin, overview https://hydra.nixos.org/job/nixpkgs/trunk/streamlit.x86_64-darwin
build 199105578 was last successful at 2022-12-01 14:30:54 (status 1): streamlit.x86_64-linux, overview https://hydra.nixos.org/job/nixpkgs/trunk/streamlit.x86_64-linux
build 199298179: bazel.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bazel.aarch64-darwin
build 200106139: bazel_3.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bazel_3.aarch64-darwin
build 199288572: bic.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bic.aarch64-darwin
build 199290462: bigloo.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bigloo.aarch64-darwin
build 199305262: blesh.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/blesh.aarch64-darwin
build 199408534: blesh.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/blesh.x86_64-darwin
build 199312335: bmon.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bmon.aarch64-darwin
build 199300985: bonmin.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bonmin.aarch64-darwin
build 199375021: bonmin.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/bonmin.x86_64-darwin
build 199290902: boost160.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/boost160.aarch64-darwin
build 199311499: cakelisp.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cakelisp.aarch64-darwin
build 199312549: cardinal.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cardinal.aarch64-darwin
build 199327314: cardinal.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/cardinal.x86_64-darwin
build 199306204: cargo-deb.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cargo-deb.aarch64-darwin
build 199285860: chuck.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/chuck.aarch64-darwin
build 199311413: classads.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/classads.aarch64-darwin
build 200106258: clickable.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/clickable.aarch64-darwin
build 199349056: clickable.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/clickable.aarch64-linux
build 199347529: clickable.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/clickable.x86_64-darwin
build 199330242: coercer.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/coercer.x86_64-darwin
build 199311345: coinlive.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/coinlive.aarch64-darwin
build 199387585: coinlive.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/coinlive.x86_64-darwin
build 199307265: contrast.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/contrast.aarch64-darwin
build 199347485: contrast.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/contrast.x86_64-darwin
build 199290291: cpuminer.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cpuminer.aarch64-darwin
build 199289848: darwin.PowerManagement.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/darwin.PowerManagement.aarch64-darwin
build 199313610: darwin.adv_cmds.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/darwin.adv_cmds.aarch64-darwin
build 199290698: darwin.dtrace.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/darwin.dtrace.aarch64-darwin
build 199283788: darwin.ios-deploy.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/darwin.ios-deploy.aarch64-darwin
build 199348365: darwin.ios-deploy.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/darwin.ios-deploy.x86_64-darwin
build 199290072: datadog-agent.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/datadog-agent.aarch64-darwin
build 199294038: datadog-process-agent.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/datadog-process-agent.aarch64-darwin
build 199290385: dia.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/dia.aarch64-darwin
build 200103170: diswall.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/diswall.aarch64-darwin
build 200098412: diswall.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/diswall.x86_64-darwin
build 199293456: docker-machine-hyperkit.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/docker-machine-hyperkit.aarch64-darwin
build 199309950: docker-machine-xhyve.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/docker-machine-xhyve.aarch64-darwin
build 199317533: ecl_16_1_2.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/ecl_16_1_2.aarch64-darwin
build 199286604: enchant1.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/enchant1.aarch64-darwin
build 199297632: esshader.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/esshader.aarch64-darwin
build 199426498: esshader.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/esshader.x86_64-darwin
build 199347238: explain.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/explain.aarch64-linux
build 199357279: feroxbuster.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/feroxbuster.aarch64-linux
build 199295829: foxotron.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/foxotron.aarch64-darwin
build 199293047: garmintools.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/garmintools.aarch64-darwin
build 199296016: gbl.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gbl.aarch64-darwin
build 200106117: giac.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/giac.aarch64-darwin
build 199317937: gitit.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gitit.aarch64-darwin
build 199306316: glslviewer.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/glslviewer.aarch64-darwin
build 199299127: gmp4.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gmp4.aarch64-darwin
build 198195603: gmp4.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/gmp4.aarch64-linux
build 199296414: gmp5.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gmp5.aarch64-darwin
build 199361888: gnome-extension-manager.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/gnome-extension-manager.aarch64-linux
build 199307152: gnome.eog.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gnome.eog.aarch64-darwin
build 199354426: gnome.eog.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/gnome.eog.x86_64-darwin
build 199385409: got.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/got.x86_64-darwin
build 199393292: grub2_xen.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/grub2_xen.aarch64-linux
build 199839280: gwyddion.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/gwyddion.aarch64-darwin
build 199292295: hatch.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/hatch.aarch64-darwin
build 199000983: hatch.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/hatch.x86_64-darwin
build 199290031: haven-cli.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/haven-cli.aarch64-darwin
build 199293280: hepmc3.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/hepmc3.aarch64-darwin
build 199297022: htmlcxx.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/htmlcxx.aarch64-darwin
build 199306663: imagelol.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/imagelol.aarch64-darwin
build 199108827: imhex.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/imhex.aarch64-linux
build 199317717: imlib.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/imlib.aarch64-darwin
build 199289581: inform7.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/inform7.aarch64-darwin
build 199289961: inputplug.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/inputplug.aarch64-darwin
build 199376120: inputplug.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/inputplug.x86_64-darwin
build 198124329: isl_0_24.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/isl_0_24.aarch64-linux
build 199309325: isso.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/isso.aarch64-darwin
build 199289008: john.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/john.aarch64-darwin
build 199301627: jsonwatch.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/jsonwatch.aarch64-darwin
build 199287638: jumanpp.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/jumanpp.aarch64-darwin
build 199305447: junkie.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/junkie.aarch64-darwin
build 199312393: kamid.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/kamid.aarch64-darwin
build 199352026: kamid.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/kamid.x86_64-darwin
build 199310484: kappanhang.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/kappanhang.aarch64-darwin
build 199406286: kappanhang.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/kappanhang.x86_64-darwin
build 199312515: kotatogram-desktop.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/kotatogram-desktop.aarch64-darwin
build 199317019: lcdproc.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lcdproc.aarch64-darwin
build 200011894: libLAS.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libLAS.aarch64-darwin
build 199314507: libacr38u.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libacr38u.aarch64-darwin
build 199313370: libaosd.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libaosd.aarch64-darwin
build 199305110: libbde.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libbde.aarch64-darwin
build 199315332: libffcall.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libffcall.aarch64-darwin
build 199298649: libffi_3_3.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libffi_3_3.aarch64-darwin
build 199316925: libfreefare.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libfreefare.aarch64-darwin
build 199301631: libhdhomerun.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libhdhomerun.aarch64-darwin
build 199400617: libkrunfw.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/libkrunfw.aarch64-linux
build 199297682: liboil.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/liboil.aarch64-darwin
build 199294142: libportal-qt5.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libportal-qt5.aarch64-darwin
build 199338186: libportal-qt5.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/libportal-qt5.aarch64-linux
build 199403407: libportal-qt5.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/libportal-qt5.x86_64-darwin
build 199413066: libportal-qt5.x86_64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/libportal-qt5.x86_64-linux
build 199301767: libsForQt5.libopenshot-audio.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsForQt5.libopenshot-audio.aarch64-darwin
build 199301979: libsForQt5.qt3d.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsForQt5.qt3d.aarch64-darwin
build 199301720: libsForQt5.qt5.qt3d.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsForQt5.qt5.qt3d.aarch64-darwin
build 199313511: libsForQt512.libopenshot-audio.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsForQt512.libopenshot-audio.aarch64-darwin
build 199335098: libsForQt512.qcoro.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/libsForQt512.qcoro.aarch64-linux
build 199290307: libsForQt514.libopenshot-audio.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsForQt514.libopenshot-audio.aarch64-darwin
build 199291250: libsForQt515.libopenshot-audio.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsForQt515.libopenshot-audio.aarch64-darwin
build 199290507: libsForQt515.qt3d.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsForQt515.qt3d.aarch64-darwin
build 199300070: libsForQt515.qt5.qt3d.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsForQt515.qt5.qt3d.aarch64-darwin
build 199300441: libsnark.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libsnark.aarch64-darwin
build 198238895: libstdcxx5.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/libstdcxx5.aarch64-linux
build 199310935: libticables2.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libticables2.aarch64-darwin
build 199294208: libtommath.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libtommath.aarch64-darwin
build 199991357: libtransmission.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libtransmission.aarch64-darwin
build 199335943: lightningcss.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/lightningcss.aarch64-linux
build 199004155: linuxPackages-libre.qc71_laptop.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/linuxPackages-libre.qc71_laptop.aarch64-linux
build 199003046: linuxPackages-libre.vmm_clock.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/linuxPackages-libre.vmm_clock.aarch64-linux
build 199292543: litefs.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/litefs.aarch64-darwin
build 199373931: litefs.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/litefs.x86_64-darwin
build 199291184: lldb_10.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lldb_10.aarch64-darwin
build 199282695: lldb_5.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lldb_5.aarch64-darwin
build 199283711: lldb_6.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lldb_6.aarch64-darwin
build 199309769: lldb_7.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lldb_7.aarch64-darwin
build 199405984: lsirec.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/lsirec.aarch64-linux
build 199316842: lsyncd.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/lsyncd.aarch64-darwin
build 199297564: m17-cxx-demod.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/m17-cxx-demod.aarch64-darwin
build 199443013: m17-cxx-demod.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/m17-cxx-demod.x86_64-darwin
build 199302114: m4rie.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/m4rie.aarch64-darwin
build 198985045: mariadb-embedded.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/mariadb-embedded.aarch64-linux
build 199290732: metricbeat7.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/metricbeat7.aarch64-darwin
build 199296327: modsecurity_standalone.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/modsecurity_standalone.aarch64-darwin
build 199294270: mongoose.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/mongoose.aarch64-darwin
build 199296711: motion.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/motion.aarch64-darwin
build 199296868: mx-puppet-discord.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/mx-puppet-discord.aarch64-darwin
build 199299315: mynewt-newtmgr.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/mynewt-newtmgr.aarch64-darwin
build 199377661: mynewt-newtmgr.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/mynewt-newtmgr.x86_64-darwin
build 199315620: netcat-openbsd.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/netcat-openbsd.aarch64-darwin
build 199398013: netcat-openbsd.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/netcat-openbsd.x86_64-darwin
build 200103107: nix-serve-ng.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/nix-serve-ng.aarch64-darwin
build 200098073: nix-serve-ng.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/nix-serve-ng.x86_64-darwin
build 199301963: nlojet.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/nlojet.aarch64-darwin
build 199291034: nnpdf.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/nnpdf.aarch64-darwin
build 199318022: noah.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/noah.aarch64-darwin
build 199313248: ns-3.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/ns-3.aarch64-darwin
build 199287287: nsncd.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/nsncd.aarch64-darwin
build 198986834: nsncd.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/nsncd.x86_64-darwin
build 199376024: o.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/o.aarch64-linux
build 199003883: obs-studio-plugins.input-overlay.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/obs-studio-plugins.input-overlay.aarch64-linux
build 199297824: oneko.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/oneko.aarch64-darwin
build 199398895: openbangla-keyboard.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/openbangla-keyboard.aarch64-linux
build 199370791: opendungeons.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/opendungeons.aarch64-linux
build 199302272: openslp.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/openslp.aarch64-darwin
build 199376001: openspades.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/openspades.aarch64-linux
build 199312067: owncloud-client.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/owncloud-client.aarch64-darwin
build 198987370: owncloud-client.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/owncloud-client.x86_64-darwin
build 199441494: panopticon.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/panopticon.aarch64-linux
build 199283731: persepolis.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/persepolis.aarch64-darwin
build 199109186: persepolis.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/persepolis.x86_64-darwin
build 199388592: phonemizer.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/phonemizer.aarch64-linux
build 199387603: phonemizer.x86_64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/phonemizer.x86_64-linux
build 199385432: php82Extensions.datadog_trace.x86_64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/php82Extensions.datadog_trace.x86_64-linux
build 199299142: polyml57.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/polyml57.aarch64-darwin
build 199319384: promql-cli.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/promql-cli.aarch64-darwin
build 199386882: promql-cli.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/promql-cli.x86_64-darwin
build 200106263: pwndbg.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/pwndbg.aarch64-darwin
build 199421106: pypy39.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/pypy39.x86_64-darwin
build 199326623: qdrant.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/qdrant.x86_64-darwin
build 199305476: qnotero.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/qnotero.aarch64-darwin
build 199284854: qremotecontrol-server.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/qremotecontrol-server.aarch64-darwin
build 199347256: qremotecontrol-server.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/qremotecontrol-server.x86_64-darwin
build 199298071: qt5.qt3d.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/qt5.qt3d.aarch64-darwin
build 199296700: qt515.qt3d.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/qt515.qt3d.aarch64-darwin
build 199408575: quake3e.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/quake3e.aarch64-linux
build 199384569: quantumminigolf.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/quantumminigolf.aarch64-linux
build 199306245: quartz-wm.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/quartz-wm.aarch64-darwin
build 199404520: rlaunch.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/rlaunch.x86_64-darwin
build 199294276: rlottie.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/rlottie.aarch64-darwin
build 199286295: rojo.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/rojo.aarch64-darwin
build 199426821: rojo.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/rojo.x86_64-darwin
build 199298235: rustypaste.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/rustypaste.aarch64-darwin
build 199350411: rustypaste.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/rustypaste.x86_64-darwin
build 199290338: sacrifice.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/sacrifice.aarch64-darwin
build 199290032: sbcl_2_0_9.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/sbcl_2_0_9.aarch64-darwin
build 199293975: sbcl_2_1_1.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/sbcl_2_1_1.aarch64-darwin
build 199315298: scid.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/scid.aarch64-darwin
build 199372333: scid.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/scid.x86_64-darwin
build 199310276: scummvm.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/scummvm.aarch64-darwin
build 199300536: securefs.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/securefs.aarch64-darwin
build 199282582: sherpa.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/sherpa.aarch64-darwin
build 199342486: smlnj.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/smlnj.x86_64-darwin
build 199407417: snapcast.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/snapcast.x86_64-darwin
build 199292910: solana-validator.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/solana-validator.aarch64-darwin
build 199443393: solana-validator.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/solana-validator.x86_64-darwin
build 199297548: solicurses.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/solicurses.aarch64-darwin
build 199407027: solicurses.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/solicurses.x86_64-darwin
build 199303915: spidermonkey_78.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/spidermonkey_78.aarch64-darwin
build 199000656: spring.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/spring.aarch64-linux
build 198190178: srelay.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/srelay.aarch64-linux
build 199377974: stepmania.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/stepmania.aarch64-linux
build 200104776: strace-analyzer.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/strace-analyzer.aarch64-linux
build 199314673: subunit.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/subunit.aarch64-darwin
build 199385033: superiotool.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/superiotool.aarch64-linux
build 199286797: sylpheed.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/sylpheed.aarch64-darwin
build 199289482: symbolic-preview.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/symbolic-preview.aarch64-darwin
build 199365986: symbolic-preview.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/symbolic-preview.x86_64-darwin
build 199308381: telepathy-mission-control.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/telepathy-mission-control.aarch64-darwin
build 199304683: terra.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/terra.aarch64-darwin
build 199290771: tests.cc-wrapper.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/tests.cc-wrapper.aarch64-darwin
build 199311100: tests.cc-wrapper-clang.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/tests.cc-wrapper-clang.aarch64-darwin
build 199302704: tests.cc-wrapper-libcxx.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/tests.cc-wrapper-libcxx.aarch64-darwin
build 199301501: texture-synthesis.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/texture-synthesis.aarch64-darwin
build 199288013: thepeg.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/thepeg.aarch64-darwin
build 199991354: threatest.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/threatest.aarch64-darwin
build 199296963: timeline.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/timeline.aarch64-darwin
build 199283095: transmission.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/transmission.aarch64-darwin
build 199284505: trashy.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/trashy.aarch64-darwin
build 199365782: trashy.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/trashy.x86_64-darwin
build 199315472: tsduck.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/tsduck.aarch64-darwin
build 199343738: tsduck.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/tsduck.x86_64-darwin
build 199308357: ttfautohint.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/ttfautohint.aarch64-darwin
build 199297242: umurmur.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/umurmur.aarch64-darwin
build 199382671: usbimager.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/usbimager.aarch64-linux
build 199306221: vc_0_7.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/vc_0_7.aarch64-darwin
build 199294934: vt-cli.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/vt-cli.aarch64-darwin
build 199420696: vt-cli.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/vt-cli.x86_64-darwin
build 199380356: vtm.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/vtm.aarch64-linux
build 199306993: vulkan-caps-viewer.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/vulkan-caps-viewer.aarch64-darwin
build 199364518: vulkan-caps-viewer.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/vulkan-caps-viewer.x86_64-darwin
build 198119738: wrk2.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/wrk2.aarch64-linux
build 199298864: x11_ssh_askpass.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/x11_ssh_askpass.aarch64-darwin
build 198209796: xe-guest-utilities.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/xe-guest-utilities.aarch64-linux
build 199291697: xearth.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/xearth.aarch64-darwin
build 199284650: xedit.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/xedit.aarch64-darwin
build 199403270: xedit.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/xedit.x86_64-darwin
build 199284061: xhyve.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/xhyve.aarch64-darwin
build 199305810: xskat.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/xskat.aarch64-darwin
build 199285511: xsok.aarch64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/xsok.aarch64-darwin
build 199330173: xtreemfs.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/xtreemfs.aarch64-linux
build 198200156: yersinia.aarch64-linux was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/yersinia.aarch64-linux
build 199424762: zenith-nvidia.x86_64-darwin was never successful, overview https://hydra.nixos.org/job/nixpkgs/trunk/zenith-nvidia.x86_64-darwin
```

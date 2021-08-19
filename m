From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-47 -> 2.33-49
Date: Thu, 19 Aug 2021 05:57:47 +0000
Message-ID: <134765.patch.e78c29201090@nixpkgs.nixlore.dev>
In-Reply-To: <134765@nixpkgs.nixlore.dev>
References: <134765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134765/commits/e78c29201090fee21ae31fc29d34a1b328cecc86
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sourceware.org/bugzilla/show_bug.cgi?id=28213
---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 56984 -> 58508 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index 59230761cd432b3ae6e9a6bad5b7367b138426ab..95edf3cfedd57b7db9782c88de575a9a8a9f176c 100644
GIT binary patch
delta 3264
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
T&fn)r{UtAQLE!UVPi6)H;h<^Q

delta 1728
zcmeA<$vk5(^M?1=>(9nk=ifFH_`my?$eac1zDZe5%CUW8c9O~dQqEas&qlr#+>X}{
ze|_dLGiCY7o|^A>Wj#-p<(O-1OLP!AE_8p7wOr-#`-0!f4mCxZY35&?F51DNa)7%e
z_i?3PcA0>yflg;~Z_M_WTVsS1t9wplo5|kjsqSQTzOm)-*Ts=<PW`Rl_d+LkQD)`s
zFA=xIZ=XGoXE{;&u$Y1uk9O0`%yoI;=4sEpZygIS@l$A!d~i6HFOWsEW=qrWKaB>L
z44RoGm{YUL9r?0a9qqY4ei0N~e9*MU#@9Zi{cy>OPdaL82iaepv#~x^|96Qk_vNf@
zImf@=I`*l)f49`i6AV|FyH5B#sLu(u(XVNc+_(6%7?aPuGg&e#{HhwlUi8U$E@aSq
z_D+8F+EW7gue3S1zI|ME{d={zc=JKin-9gl2#Fg1+n05<%&XE%MYXo)P~e@iN7LGG
z^m!JiY!SY0RDR)j+9i#-r*4(JQn%yu`>}3De^;b?6py9`!!E@;3yxPFo#<{fWlBlC
z=xmXTEWd-AmFy(vzkc0uufnV0p;3pfVPNVi-R4sll$4UP1gw*-EKe*8)Nd62am_BZ
zJ;OombIOE%XB(LVE0k|Ep5zIYICJyBG_Qx|n_@4U=v0f$^3^vvRHmIJt$f<x?TNC-
z8X1ynHQEf<<+M3koqH}E;J+X<|KkyJez`ii`t+L;-}X!Ev;{vi+<bN8oW4{~mALS(
zz18PG&JAmiEnI)A^3?gnr>t2=toTm<2p2tZJe;e+mh+hA8m0{&rYU*rEnYosS*^gN
z`o?`iZw`O@ceOpgx4_17mJ9o|msMijpWb|%_9x=Tl;3MYQiIQi|I5D;@PE_oEnYp0
zpCo;+&pv8i&m=Tq`h_VUg;aLklzslV(qNX|gnT(kGY8{{Rb4p~pZqvfuy@f9_7y8M
zY%Y2A{o5qb&$d>zriJ5J!)%TXHWEiPO)OULJ)^$;tL--<zIUvX8V?<Gylh{xW#R;P
zOW}!k3oi?wbvAhtp!@l@q<#M0*o~j(HkB-iu)i785b~<ZCqt&5iDULJujRX1d(6Y;
zUK4UsmcJ9o^XjU~Y3VmhZl{)%HqQz5*RwM?l6ms6)-2QcFD>S<?L4s2rzJDYzrpI;
z$NcH>DoY>8ANsoT%5J^gRyzfYOP;Pguzy;aUhCss7d7s&7(aNFTXwd*H(u(^Um20D
z_m}rZPV?<f{qQn>%``QG$ye()IheR_%&gvc`P-zF6qUCJ{2uMdoE3Mc&-V1aXR8nI
zOxb_uiJs-DHT#2%B$}T3D!k))T7G?->Yu9Ho8N{#sft_t@K)mOP8sE>^6QmB-&XaX
zn|$47SI_S2M+`XHPW#_Cyd%77;rCT;OCBD!sNdP`EV|WBVWQH!y$5G1l|_0MItbK1
zImuF+m!i4qnCDscpkPa{ohQ~l{<WC3RlYsm$b<d=-6OKOjPo777S4JpRn<Nx-llAa
z$HeX#4Yy+^SvbXp+<e%-ZP96?zam>MrKh^s1e|%Z=irP97fNy+g)H}cUM^ANQ1+no
zd0@-YC3+k9%93{Oijq*6S3P(7vKK}>R0IsIkJL~8+#)ioX>YCdn|L0Pzplw*_s@R_
zcIi2CtEkGMhh>rD#h=D2-W)aI`&YA3NAJ^vxQi=Qj-^aqxX|vtliZ45$6v}7?bNDC
z6w~4O8~Lx`gI9FP?kWj8qh93)hnF*)PoLEgo@CW!xnkBi{~zW(+Q+w;eC~cUEz^H>
zN>$jm;+==p>V3{?+db!QbCW!_Ty~1C-Dl_0(|7nAO;(&;FzMi*50-52mO33-ZMFGG
z@{e=64(zusetJ{We4y=?puqC5XJM(PSNdOBsu(R0{Gz;ahtyBeB*nZ4PJ>;Rk+U8~
zKajHB&nOwmcgw%4kAMDI<vU&%R;r~gon?BjVbeCX$1w*Yjvk7xpY(6Tv2zk!C;WpF
zO&bM6RgZg?x8=0{-tlUI6YCyft<6sZ9<1MVrMNS{w(?c-jklNA)z{qne1Gn@s=vi)
zPOJF~Zya%T+QvJlCYHghsi3{0W&0&2@m=eZcdk{)G?6)ObbF)pv2SV9Px>x>BX)QO
zlj_F1N1S(E7m<A|KlyN=m8g0B<Ar;!zSNlZd{IojVSvcG8#5-S|JM`seNunTsNl}m
z-N)~i*UH!J-hZvE>($<~F<Xw?1=jwTcI2-8RnWTK_uRRLpzQy9x7hCccK+A(>&Mk=
z|NlMOY5(Ht|Ju&4JO9lsVs?A|=2wez<W)Oc_pA@Av;rGjs=O4`7{9M-I-BHZ_~e3_
z#sOx&E+>x4mb@yitNRyN@72_InRj<VlJ_oyUmG8_MzcoWe9i9=a@DMJ;jT~S^B?n+
J#u+g)002XSW<>x1

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index e651a8effac9..d2d7b6cc064c 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -42,7 +42,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-47";
+  patchSuffix = "-49";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-47-gb5711025bc
+          glibc-2.33-49-g22d37364ae
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.

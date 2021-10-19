From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-55 -> 2.33-56
Date: Tue, 19 Oct 2021 03:19:17 +0000
Message-ID: <142165.patch.2f0a0cb9741a@nixpkgs.nixlore.dev>
In-Reply-To: <142165@nixpkgs.nixlore.dev>
References: <142165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142165/commits/2f0a0cb9741abc5d653d71e407ff2c1c033668e7
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 62804 -> 63411 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index a5f8154dd823b5bb102939c3af48b6b9c0522140..3dc7774cf8416bfcb829fd28dc4c554295c1bdf8 100644
GIT binary patch
delta 1965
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

delta 1353
zcmdn|p83iv<_+>6>T~mNn+g1z^M~tf{4TY5+LIQ=-O6itE`FpTS$f)T-nU%6o0i;Y
zcq=jS_FCs}_sfr8UcGkNyD)JL+0VWz{(IV=e4OXCFKg!c*-w7BwDd0#zsK{gA*yh~
zLJ^1MPjw?FnRw<eesC=%%!pl+)zD&Dncp<+8PQ%7YwL{ubTCc)@xZaRev$V*%lrLo
zO7#<x-=we4usRw1bMbcOqJ%G;`3o1F%TRvFz^8XCb3uQ#jO3gP2U_zCwPr~j{wjNm
z<xP?ZN9YHxt87NI7ta@Jttx);)*|}azxdQ&Jd<nI$Fm%it`}G^)m|>?eCEMLM(ZD)
zztB0o%ynMilqdhzeKP(t>0fB|^tA!?T-B3y9x7a#dwXI;)0rEmj>@j}P@GzjVLfs2
zqtu07f0-Flx2)+n%sWY9Y5Un(HHKx^9)2r%U&>WH^$2(8nW~d#gl%7OpFdK2=){b#
zZU^6HtTJ3@FC}5V|J$yslaJ5;xIwUx(^aBAi*=Xv1oO2qe?#AdmoQ(h+4$hdx>T+w
z$wjgC+Jei3Z{6`+aFB1a%u7Q-*E`MilJoMH{yO+!(UNug2iSQ(rL!Ehk>KZj^e|(p
zX#r;hpIEihw-~jgE$J+^Dc%>V_?kl(9NqCeB)h`Vbx%uTOKa#ZH{-{9xe`AvldODi
z*YIm;R+Q*xlaS{gwjoVdqh|A-oYA!;fveozR#=OTv3`>hznF>6L<7y1iK(r63qSoT
zUZTAu^;Y0w<F<}1u6~@FUdbsXcV!kYjVRMkS^a@yhe|_MsMXrmyHo#OXeuw@_%M5o
z)-_k>P_C$Tz0>ngPL<p#c;UhBDCu3#m;Bb*Qs}qAb@AcP4bF#>FSmW{@bRuZX=IWc
zyhANK?2%rwyQV|^q)yG$KRf3p-wnU`jNK&TLi*3EbLU+?F=x|s%P^k3dMV2fFY!5J
z@M+JE%KGICC;VFH=gd@lB76HxgLRq=PkJu5eT>bMGM(*TouMfBg?;bFeZq5HQ+oI=
zWXq=b9XP~1p@qS7Vi1e?t+^f(_nN;`5)S0_^fTW3_|0GI_kW*$y`EYxWEI?)_Tc5k
zi}8OC>i5cXvuzKXvudux@oDv|+n;jnU&0=+@JH%wEgrLrR(Bsyuh@GxNka9D`kJ?;
z6%1=QEI$i{zutZI?mx%fhW0O-?Ebm_cNcka|J|iG{C*4dj9mHCcD3=gNH!hvn47Wv
z_UbUU-dFZcJL1=Ee_b8RQMF*<-zD{4=2MzIl2dK$q<RlmEjzMq-lU~6Rv%78a|Q2O
zcKhX#Fr6gE)j^fZj;!0KvXMp8Vxq7Suf~FvGpDauV9(c8b~nc0P0O7fHNs23KT&_B
z{-r<UtkY-j{9kFC3@mo<`Ij@tZqeFMvv+!Jmw&GH*VLOa^R`jO{H<m}@!8jx$ZxZ-
znp!_|t-Xx?hfhr(e{DT@=Ud<#{rzYECR~&MpwwADC&g%H>E{T)asjC=zVjMn)g4S{
zx)*8uo*#a7Ti~IKx^XryoKEjw|D@*j-0yik$FmY2|2r{Xa{v78*Vnd(tk2o<Xa(n0
z@ypNpcJ46{+LrB_xIFn#k*|ip<_~*f-(NPGfA5!_uYdiX#90M>!b>f`-R;(vSh!mG
z-A-M-uI(o@gD-CFFxvj&@czwC)fcpri~1L&f4o1{Q0$ZLRKscCbEg<i`!e;E#HJVX
z=7c12#qqLUXgjhfeCdB?*WV5QlC0z<4(Ijj?eBB{cj$ni^U=OIvsX!LrHw!A7M?iU
z)hMW0?^2-W#c5kTpW6Rede;8VGoF^Unz28B9da+~-kq0h^_NeaKQU@u$(y2InH6(a
hCS5L`@uZjY<5oR8vCle*QPcl3b?-8E`B%ft005*PsWkuq

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index dbb9f3ffa877..20e7c349dd18 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -44,7 +44,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-55";
+  patchSuffix = "-56";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-55-g4b95183785
+          glibc-2.33-56-g6090cf1330
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.

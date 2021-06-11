From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.32-46 -> 2.32-48
Date: Fri, 11 Jun 2021 12:42:33 +0000
Message-ID: <126594.patch.d7dce44057ab@nixpkgs.nixlore.dev>
In-Reply-To: <126594@nixpkgs.nixlore.dev>
References: <126594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126594/commits/d7dce44057ab4205f837587c7acae1b42d9d8603
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sourceware.org/bugzilla/show_bug.cgi?id=27896
https://nvd.nist.gov/vuln/detail/CVE-2021-33574
(cherry picked from commit e58564267b173d51157847eb5453bfa735268604)
---
 .../libraries/glibc/2.32-master.patch.gz      | Bin 65492 -> 66850 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.32-master.patch.gz b/pkgs/development/libraries/glibc/2.32-master.patch.gz
index 2fda4294130a8676fc706ce7adb4b8cbe8878aab..8ea998b5bea2cb66113573133190ff3a75fd51d6 100644
GIT binary patch
delta 1406
zcmccepLtOi%Z45Q>y-*Tgi_QP{%d-EcwOk2s+gi681{Af(wVcRqNSEBn;8`)At@at
zB|Te8ZP~2Z%(oYxJT~pw$z^N@)M_SaGB7aw|Gy?SH~+Soz`r?vxD@A4J6NXi`m9k~
zV&p@<yxlBo+r^v>Ii`3VoAq?MN0@N^iTe9@Cr;8-b)K}=LCA2LPvDdKy)WNAyt^dy
z?{sO#qIE@LH$U|)Kd`Oj535N*t$j@U<WT<Y8`n6#l%G@BvV+%t-mk#LUyh&AsP*|j
zS;e|W_o33kNAEb({yELvyU#b_&W!z!+qdj13|QDEmc(2x+Q6!?<WAtG4aYv2)yi@o
zwZ8o&zw1NZ#o66@8GOZUGx>|-0>bM{Roi3Urdlqsol+Tk^;4?XeR*#Ej=c@6dfX8+
z{FJ8eoY|#R;inopZIw<}<g{;7|6P4^nn^`Xu7@Y=L(Q3TW}a<*J10GENR9N*y!<rk
zT2S!vbIYE5s3;JWey`J`E+n^Y!JMa3!GVH4O3O>$9uk>%@69XQol7hIZa?wTG-&E=
zs9%w~Zo?v@Lu^Jj!@B1E|F!#dt6k`)rDh*C=J}{C6WrX$d~AB&@goTi{RwO#Me)4`
zizhtZ^V3FJNs*`Vky5?a@BF^icc=BZ{b}49vNu&JMP;4Hudn86yKRy<1b7!H|2g+>
zgYxA(!~eP8W^SvB$=ah-ZZb7N-Q8(n<V6D(MN#*9wWnT+(upo>qIwP5#reW=1s^$m
zyz|SA*{5OU_M_X=vNYouxf$*#EuS@g|1n{)|4$QMHajJ)Y+gBe?WL4|g<hcx?q6Se
z;^3;doP&9%&ZgSB)~{%}6Ds~yZU6E5eX#=1W48n^|N8fHxa1`6yC%Mk$DQj<g6uw5
zE^B!;UAw|D->v@l{s&%M+pFc?{%>sN+peFwadK+XjcXj$0>^siM{9?8do9_cQ~aaN
zbHlRgd^^{Rm7gwLTczc&??PPGj1Pe)-|vfy{cl+RJN?tMU%&p=Oskm@dvJGyw_b7a
zv&%f$w~~)Z@Xj;s4816{&}6l?h{evEd}$}=?z@p0^l{FN+M5;(HuaTtJeTYH|8Z7j
zcKbIvHosk1f4r=|;`!zF;|f_dZ<mzRTLlR|NNV(4@pY@}<m=ma<cj?}m6dR(viH>K
z{1bVlbz5d`Og^@KvBfopBEL0X+;c;i@3C!~``4hEubsbs+3cB)s>e@m<T@&;k(oZ}
zTUgQS<yX$HexDxhY@9i>z$?S9-o))apPIyx%*l#Aw-5VBA4yi;{r~=#dD~7j)Z`1?
zV&418qG{Qyt^<~Lr?rcPEpop1M9aq@{2-U`-v`~(9Njh-H+R=HHCP>ZB0eEeJ=pR8
z5$E*pjdBcuNv~IPB-=lmR4nFuNujUyU8P({sNhEfVaFp(f*#?nYY%?fc4M05eT(||
zlznWXUncKb?8cs(y4dIbRq5ld?~@+*)qbD2u}LAA`RJc~v(v%%ozj)`#9l7F7UjH@
z*@{0STtCh^<5sX!OTcusDLn`LE*MWcYV?0PqtksML#d2t<vq#HasqGI-&d&!^8U?v
zXIW8|x;l0DQQN7@yjQQeu#$7(>wAu?uemN<T>r#?fl*%jhwBv%8)l`R)qe|k{{)`C
zP$lr?QpkGKZCfsueT%yM=}g&|5{K&bMU}SfcZwIAh}^W8x5IHp*OX2H4XZYJf457_
zv-qYYZTx-0_siU=|LvVaepFR?F6*4ecI@P_PPZ-V{wRua?yzIL|HbJ)S8LQ#+hb`w
zOl-~JVg-jv@_N)ya&3`Sy=swNJmG!A**6s@6ulLEXPr3xOCh{k;p)#NS3=q*%<A%b
z%aF0bvCO^l*UySyJCCuuvsqjJ`qALiBDHRD!V+fV$h8)t*R<8P_FYz8*XKNkkx!WA
et-F(o&X>9QTt}`|aqY;mWq7#n?W7O4m>B@qw6K5x

delta 38
ucmZ3~#d768^M)P&Wt0m%gi_QP{%d-EcwOk2s+gi6$PnoIyfFPVGXnrcv=2Q1

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 3597dd70f2c9..049688cf74d3 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -42,7 +42,7 @@
 
 let
   version = "2.32";
-  patchSuffix = "-46";
+  patchSuffix = "-48";
   sha256 = "0di848ibffrnwq7g2dvgqrnn4xqhj3h96csn69q4da51ymafl9qn";
 in
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.32/master && git describe
-          glibc-2.32-46-g1799ac8eab
+          glibc-2.32-48-g16949aeaa0
           $ git show --minimal --reverse glibc-2.32.. | gzip -9n --rsyncable - > 2.32-master.patch.gz
 
          To compare the archive contents zdiff can be used.

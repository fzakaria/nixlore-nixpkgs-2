From: "SCOTT-HAMILTON" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baobab: Fix missing icons on KDE
Date: Wed, 10 Jun 2020 08:13:17 +0000
Message-ID: <90030.patch.d58823e85a35@nixpkgs.nixlore.dev>
In-Reply-To: <90030@nixpkgs.nixlore.dev>
References: <90030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90030/commits/d58823e85a35e1526759c2e7ce66022baadf6c75
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/core/baobab/baobab-icons.tar.gz   | Bin 0 -> 10240 bytes
 pkgs/desktops/gnome-3/core/baobab/default.nix |  44 ++++++++++++++----
 2 files changed, 34 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/core/baobab/baobab-icons.tar.gz

diff --git a/pkgs/desktops/gnome-3/core/baobab/baobab-icons.tar.gz b/pkgs/desktops/gnome-3/core/baobab/baobab-icons.tar.gz
new file mode 100644
index 0000000000000000000000000000000000000000..6454065d7ef2be5c84fd025843e1d278f2218a27
GIT binary patch
literal 10240
zcmc~y&d)2>XP_xCFfcGMH#KE2FfcGQH#G#&28JdkU>YQ6U|_&tXl!O~U|?WmU~0f%
zU}$J$Y{sBqN>f)s4KFP&Ni0%OU?@(`FDZeFVWUcmQ;UkRNepc<Nc<a`=_VEw=z=(U
z1$pUI_7W(L%^>lOE&dHnjLcy1Z)k38#9&}(Y;IuApkP2{cVIPcgvWnpfS)@rmlPKR
z0|T$8hf5Fx1A_nvbFeWmFvx%YpUA+#z**oCS<Jw|cmsqPf5j{-Vqjp9EOCt}3C>R|
zDNig)WhgH%*UQYyE>2D?NY%?PN}v7CMv8%fK^mkeB(o$ZmBBHkJTbE*QNc4gKTjbf
zHMbxqu_Sft?&tOl3=9$=WsapK8TmyF?tcEht_m)x#hK|Kb&0tNePwkF3=BaaHO~13
zl|`B986^zP&I*ntB}JJ@r6rm9dAh+FiAAZ7Ihon13K=CO1y=g{$wjG&C7ETZ$@#gt
z`FX`4N9pHeCa2~VrxxocRq7Te>YL~p=pPPAVr5`p{N?H57-G@e8|a%c*->Q9_Mb_Y
zmT@kvSBzTa<jT6SE0oL2QDBXn$P^J59XG)*N^yISHea~6G)|;Q=)9b(_E)8@h^1FF
z)XXlZnP$#X>y4lNchk-1j{AfztCaff{(bMv>`L#92JX|sap9fcE0#McpGlfH^S+Cd
z?f$IaD}EK#+P%3~u)|ql7w-cDhKjiMH%7vjxr;9RRZor${2h3sJt1q)`jjm`%^8=}
zuJa{7>W+HdZ?5$6^nVVP;K#L2m)Y6;Ou9l^!x+xzxm{8>XKfMcKk(r{`%SaW&5n~3
z)VS2tzj60!WPM9qoW&k}z=@wTX-=NYy=(1a&1};x9o%a7sfO0Q^EP4a^@?RbqnB)&
z{H^R=&h4NxOV4gyoOZ4F{j1fry)tK1Zn5{~Z2GWS`2yP_-_UH!X@_I?cYgl+gr$gA
zS>|;|ol%|m(~!d0gU<~UJg2Vz<FVb|HYoD;Ri^mOf6heByl;PAYU9rX)$#j#RwbRZ
z-mvdcy@AW61<z6#CUAeeI&b0)@5X`%?~~itSr|$4v!BQmh`BvcyLHXBN%8KT2WG#H
zuPm>*viW<!j5}-DFFc7}d!|Y2=<{`@^SkZcbCV0dopDT0f1k`D)%H+@<M{nOshqKA
ziY<4WtmX19-*rxH-_1F@CZ9R7l)*DQV(QbpDNDk<^unfm-S+#6&#G<T`Ma)P-mAI0
zqz_a&c)I$ztaD0e0<lL11{L|m`X&|wSpFNE86cJa=EmUi-^h5h{HI3>#8Uo)s$Bzc
z`5(^ovmH_Xvvx8tuy!)$X3YIH+{%BpEKvEM(Rg)cZcg-7$>aae@4Vg@yWMlwC2{c#
z>A2e)Q>0217?W7l1SDI-E(8QM1|=|O&fm=_9sH2_>C!i?ioV)Hn#`wI=9&ns;OK19
zh(5{@yM4vkph?Gag^w5JsAtx!e}CKZyj{X_&(F_h-{SnU@5b|c&uyOnxBqVW{Z|b0
z{h}3jm~DP!eVWdoqj9dGAcp(Yx7gm(!AnoY8!=1oo*ySN>DE-80@dclM?%iJT%FiI
z>)jlMKNbz=Sw34InkfIKs$!?*<-+qP4?LSEYu_L;dq#nH!)djy&YCTyyG$aP_AZ-J
zvGQl5tNY)q54j1}`Qo|Dop=?hcpUDQd~}u2SirHxebe_N@77+7*f_UFa>w%DJ8vJ{
zBYfcL(Qh9U7dZ5B_|N0hzxT6@`Q*!{ZletgUzcAM-St_gVgAohV`gSnyEPmv=KnLj
zza9v2OxmS0+s`&w`pVp}GY)?&i@M)h%{MpwzHXLQh8HvM-ShV}9N0N_ELd`>>v@pk
z7k{~5-iy*UHF)xx%&B?Cmh^@>AXF^#=%GD98*f~{ViRC{@g*m($-Endf`V^Z0|LVe
zj~?0)Bm7P}L2i56amkEVx8x={Rm&fE6e$?4a%M$+LiwwOoBR8X6W9**Gw-P?OZnOI
z<LB@Aw{a%FE=VwcKQ=$kw<rG0I<5GS%$ScaUN9%~XsrAzb$`mP`7BKKo1T6xNnL20
z^kCnS&)y7oY}Hr&F|=2?y0`UM2jlTT`=jPH-?$Avw;lR^QMKf@OvX%2`>d>YT#S{>
zuOHuj-uU70&Z|$lH>fFPH|%NLARfi7V6lACpG7Zv7#-%=PmfA#QnKS`C}B`I=zZ|1
z<cS3({4+oMPqSK|dz;}Co5D_^MPGjZzO$iu+TXd)nKk~3s{Io<F+D)<Ig8g^`^hIB
z-B@@pXt``VAH(6y-;WBGnDjF|)tr;#pRAC%z==6aUq;LG-sVElv;E5X2PDdRf>cb~
zWsmf!BtExU(;*NS;T`dJa{V-=uNL=gc0B6(dt!RPw(~C%OY>G+Og`~wwe#K$#d3Ll
zLihGGZrIfmt?2u7lEXi)iU*gMJyhCs;QwL=uh!uI*1<-%UvYe2qxGBHe$D!y*BKw2
z$=#A~ko(gtVJ6?MsNfAg>=z9-6t8u-d&p>oY=4ozjA=s+r(tI@v!?KxuJaQ-Q!d`S
z#C^J?;Ih%7d!?Jz<W3n)%G0{Z_hfy;<5_E+*w!3$)ZX&Jdf`gz{#~b8OcSDY6N`O+
zdZ(HAJxWR4a_A5Lg#An#*Y4JB`{5oxpY!Bo{j}311#bfM*(R|qN_;RiJ3Zcp!J_kq
zV^#x;+uu2Ahoa{l_ej6PX)WrdmcC<0q2z}0xd*<BpW9cleLs8Nvj6K_zjZWDc(9!z
z<#My0&+9Wu0h0u+XC3O?CSt-S_gn7a(bcS4-v8d{@o8T(YhgWH&GlB0x!wF<oq&(N
zvBX_Z?s?1GbPv1!p1xP&#c3reHIsODlQ@&#o8u0=d)qYk-S5MnzDoSGPdu~C&LfGv
z!BJCkqwvjj-=<mU96q>fY0KW%8Gc^N8j5me#LJ$WFsWXqwx*}C{`&hD>JP#h5~78q
z8r-uv_2Zn2!;Bah!VLQA_-^c+ub(d?_xbykADXEFcN^93t=?9=x~{tO=iOVDbG|aA
z-4@^Q`1t>QZ`NHow)uQ-y}8$ehPNi`CZ6PJ`^C=qqhilgxy_IFZxG&i*imz~nw9;_
zFYj*EzZNZjUHhKx-0lOsF5%Y%&c2&Bb1D1gzXEeo{FfKpc|G0ai@I9Z>`ivR?DuM|
zV*gV6t7+A)1DmF*y*%hq`J~VFDbI{t-48vDVNXw5FOnACcrt0Z?gyXKp`o)n-UuEH
z*c-Q(MJb3gpz<24Hs|i$!hU;%-&EB*>s{ZnWTCxv==?=f=j82u>L|FP!ZD;}^%f6R
z0iItk?NoJaD_*j!ndi4*u5`-My3Ieft()Gltp4f)@5Y;j&s%+d1xFcdVRc~G#doQ>
zLGH`@R>?~;ZPQ;iPk-0?Ddy;@>Z6}ORBYL|c>fI(<5`Dd{`?btQ+eCt<nM@;T1?HR
zvP&`>#28F?Rko~eZe>`);?4eMM?fEICZA)ff3q$7niQ_C*|yvM@A>kq&u@R!xs_}`
zPApqs$ZwwMl^5XkSHkPshM=aYEK?4-%wHqY{8TXPmGGobkFyR}%ztJ5W@eVg%d96q
zepNo35OvsVUE<1Tn$r@KB$HNdTJl75set;*zVO&;gWywz`>+0yf8lnmgE27j1*mo(
z`1U5G{by`6fbBmc6GKx(|KHRc-2O8hZU2E12+c8;_MZX+1A_v%{a0L7^##%XW8T2P
zz`TJ`{Rscs;nx0R{s?OSMYJBB9-AW)Dsue)^K*T-FTLAlvO$yAw^wmOK&Rtd;gwtJ
z_9Q4x+9GP;Ahr1GLG@%4HK|OgBdZM6el>^+8O-9a6B1tRl=S4_dbSNya&kAmTc@)-
zXZxG7bo=yowss}uId3oIO^>ScH!eSC`TxId@g!^JJE<8vIoXxo|NO+dbFPPp@akWt
z&#Qkkb}@AbybzlF>)h1K=lQ>ys)V0$`2O{vuF6jZ!BWN>Hs2%9?u=V5BJ2{c<(fbL
zP3-gaHxB$eaPjvNwZ4Xn%nlYu?;LaBJbC8$*QT1v73(!0i#&)BVVK9syHBO{hiuQ@
z?xVVmZZ5UcqJMwgd0y$eHLK1G2lM$Cw_JE~+^1rrOslGu!E{Nbk~tPnc3YGe9z1vC
z>q-C9qVZ~RX*Hk!th}*Da#ngm{)f5Y2Q;d^MITH)Ghg2B%(iv47iFz>b#}7-bN?um
zdvMx~gRE>UM-&=Xg&Hsj^p(s{JZrYW{!blu!`;<NcHWcCh2L)A^~ik7ykPAjMvY~8
zw;3E{S8Lj7d-C64lgNlItz96=5OZ|)*QsJ${_XA|asD9_PHkgk$hvuRQs@DDRj29y
z?}at)=;dZuveL&_{OVJ+)Lth4xXw<s>8<MW|2HcouH^W;yo>FU=H<t^1=FWm$Qla#
zQugcr+0giQNmfj<sBB2*7QNqrCKC)lwQWE6Hd1Hdl}~R%r1JBGUt}=`{M78UDt|UB
zHo<BZ=chM57L&YZ+nC9S-Sd%(w{eOQ*{^)&NXQwpgqfd?&s_3SLSp~KLpSmhU#&6!
zc-7B0_uHjS_K)XixHNm-W@y-aF+<Gj?`_tlGn)TdC_OIRvrAN>#$!R$<F05s@u{X0
z`2A$qyNna6e#}W*6`&HAkr(yeO)vM;lZ>7kgO8rpAE$}lD(#FpAb<bD3=3`%YlDri
z7uz(mO=@c`P$;a-vGB3pqvrQsW$UF!VM$y&4;+cU!g<<^fg$wuBX!0<Nj|BQ*XOI&
z+;Ce_8fy2{ufUG|@vHOV(wcQ^wxn_M*xRINO^aoJmA~%p-7|gh8_JtDaT&Pj-BD7$
z>uft==~vdbvVZ>_{MO66RejaF+^-HD$EFHQzbSHQvHj9BA*(iLp6`9Q^SsRc{69|7
ztK%O3jQXCNBbIHG^z*;J>x{q-A0=^#{b^5omYdng?)-Is!tH5&Kg%mth1}h}?$$2x
z6}#Lf)SXXy__=gyi)8<S9+o9j{p2ohe$~6R`d^Wa;q)~#_}^r=F1Q}CO72?AY!lfF
zF%8QY7g;z>W8KCTu+wDCOqP@^tJPdTFFUQ|mzwvXUngw;n`fVXY`&-SwA^rZ|DjD$
zQ>V<1h_qS~x_U{ea1dK!<aCwO@+M~c*XGOb49$DH`;@&v-WEAI121b(2|MuBFvt}H
zf+6+4(LmP!hUTX5`5!}b6Ug|Ff!XNz4?PkDmik|efq_8`T>l^0k^{;g(D8q!P6h_1
zPR6wjTR#rB`k(0xsQ$O;T|3p=Cpb``?Z4%Bv96A=D1i=r5!G1|oflj6I%d5%lwlHh
z@dty}3hTR)!m%aKlOG;yJtlD>BW8j2cNgK#eu<<S6)h1Be{aq8QManA-|c+7OerMG
z`%C=1`e&#2&zR{vqg`rtdwKMO2O;~u*sqL~`yZ{l)VS|^T<oHjGL8qf47n-=7n{P?
zTW3l$Y&E<f68j*tGRRp=dB?uv&rM{`ojy~-=y1?SfB#kM@Gbe<bp7sruex`(Mod#P
z{CH`)wQ;Ox>oU>BK@+m9@5-#2FI<!I;ue>8hgpMJ3hNwMYxb7vd+Z09Hy?1{;VSH9
zqq?Bv--XP~BUehkeVmXk<@2}Es$u&-W)n@VElVCh$~XA<v%X#JXw9YP$%=hnWA&Lg
zyxiZ|c<JD$g4R6l5TW$ziQJ;<OJ~k}r4y}tS=U+2x=2=X;bi5FM^0b+X2Vb^+1)Ar
zQu*)1OPjdLe<`JzUa-`<b}HkX<@?_~J`5GF%cs76cp=37q?9@LuVU_{nUam?71Nz(
zhVZ`j5NOKuKj5Q#c~|qUDPammnUhXWwLaa`Bl&EJ{gXYRM~{h_TW;>+YLM)l`tW&t
z$^QLcUM~_--g9H>V?_apoci~2%Rfb!d`~nz!{q)gfMLSo=3rNLW_gwxyW0j&{(jgI
zWVA5p-?s%8bG|pf&r8-TP%t;vQq7BhZmhI{kAZXHeGY#Wsnqa@d-qt@uA1<S-RIPs
z_Z_Dj@7<sM{C;&Q%aN_-<`QY44{d_grgD5O-tzl#=cHR193DH5Kh`&|p1WF0zq9F(
zDZ`dE9cK*Ktfor-C|Oofzv1Wg&+?CjEB9ybeph6FNo?1th1LvS#);c_E$x^dS5J@k
z?YXLZ_xkUwWwz<!_V*X6Yn|%5we9MGC85n8$_zQiIhhCg+?RIs?A_?|xUan{D&sk~
z_SA`m4|XoUC)v%rK3(<hv`I%eMZ2`FZmjwJdVk$Ad&b?DEP`(RY2gHwA0xPG19^WG
WkA}c#2#kinXb6mkz-S0y2>}2c=RpDh

literal 0
HcmV?d00001

diff --git a/pkgs/desktops/gnome-3/core/baobab/default.nix b/pkgs/desktops/gnome-3/core/baobab/default.nix
index af39d3a3c053..806d53e6f16a 100644
--- a/pkgs/desktops/gnome-3/core/baobab/default.nix
+++ b/pkgs/desktops/gnome-3/core/baobab/default.nix
@@ -1,30 +1,54 @@
-{ stdenv, gettext, fetchurl, vala, desktop-file-utils
-, meson, ninja, pkgconfig, gtk3, glib, libxml2
-, wrapGAppsHook, itstool, gnome3 }:
-
+{ stdenv, lib, gettext, fetchurl, vala, desktop-file-utils
+, meson , ninja , pkgconfig , gtk3 , glib , libxml2
+, wrapGAppsHook , itstool , gnome3
+, gnused
+}:
 let
   pname = "baobab";
   version = "3.34.0";
 in stdenv.mkDerivation rec {
+
   name = "${pname}-${version}";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
-    sha256 = "01w6m5ylyqs4wslpjn1hg6n6ynwh3rghksak0qs8r9m6dm3dkss6";
-  };
+  srcs = [ (fetchurl {
+      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";
+      sha256 = "01w6m5ylyqs4wslpjn1hg6n6ynwh3rghksak0qs8r9m6dm3dkss6";
+    })
+    ./baobab-icons.tar.gz
+  ];
+
+  sourceRoot = "${name}";
 
   nativeBuildInputs = [ meson ninja pkgconfig vala gettext itstool libxml2 desktop-file-utils wrapGAppsHook ];
-  buildInputs = [ gtk3 glib gnome3.adwaita-icon-theme ];
+  buildInputs = [ gnused gtk3 glib gnome3.adwaita-icon-theme ];
 
   doCheck = true;
 
+  postPatch = ''
+    cp -r ../icons .
+  '';
+
+  # Deletes traductions for Icon Entry in .desktop
+  # And deletes the NotShowIn=KDE thing.
+  postBuild = ''
+    sed -i "/^Icon\[.*\].*$/d" data/org.gnome.baobab.desktop
+    sed -i "/^NotShowIn=KDE;$/d" data/org.gnome.baobab.desktop
+  '';
+
+  postInstall = ''
+    install -Dm 644 ../icons/16-app-icon.png $out/share/icons/hicolor/16x16/apps/org.gnome.baobab.png
+    install -Dm 644 ../icons/22-app-icon.png $out/share/icons/hicolor/22x22/apps/org.gnome.baobab.png
+    install -Dm 644 ../icons/32-app-icon.png $out/share/icons/hicolor/32x32/apps/org.gnome.baobab.png
+    install -Dm 644 ../icons/48-app-icon.png $out/share/icons/hicolor/48x48/apps/org.gnome.baobab.png
+  '';
+
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = pname;
     };
   };
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Graphical application to analyse disk usage in any GNOME environment";
     homepage = "https://wiki.gnome.org/Apps/DiskUsageAnalyzer";
     license = licenses.gpl2;

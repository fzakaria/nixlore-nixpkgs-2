From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.32-40 -> 2.32-46
Date: Wed, 14 Apr 2021 07:21:32 +0000
Message-ID: <119396.patch.ba793bcaa80e@nixpkgs.nixlore.dev>
In-Reply-To: <119396@nixpkgs.nixlore.dev>
References: <119396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119396/commits/ba793bcaa80e8f8a9911f952399d26481942fec6
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.32-master.patch.gz      | Bin 58063 -> 65492 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.32-master.patch.gz b/pkgs/development/libraries/glibc/2.32-master.patch.gz
index bcf4d13443cf5e51b80d5f4cce4f65f8d4878585..2fda4294130a8676fc706ce7adb4b8cbe8878aab 100644
GIT binary patch
delta 7524
zcmX?ql=;ek<_%jO)vt+t?XPSu@SmstsGMj}&?IGUPlbYT&el7!mt+;>c7=tDyj5Np
zeZu*sPC)F>`>*ex`LS^}JL6a3#OvAp$CInmZ2tAiEPCFlx7a>O<$Re>=WN5N%Bh)d
zYYo<!{@Eb;rlt39gyhMsdkuPCoejI2Z}K~E_05c^;Gd=kMQ)}2Gx4n7qilLQ`c#lz
zh6&#*-drQ|vZE=}j(%=<z%H8IG-0iHYS7n*GXuo}s%A4V8tm+!+Z@~=dg)^0M!TiU
z)~#w`cyd`sq-K|%j9%=jwmY9*T2vgVI+M0!ZQSooYBwju<VfA?+hgaUW>m#8CAi@9
zhit2*YwWsT*s3-iQvX`8lu3JibA5`*UdGbk`InWRq`s2l5Xdr3ey8%y!R)MnyWYNC
z2QwU|8SVbYeo$6ux}aZ+LQ3+Xo_CWawo7uUZQ6KM+~8v3y<~<IzFp1-*J;jeoSql4
zWJaNF<1g*0oX1vOaDTM(<MxBKGkQ5ATKi>=m@2$UY<m#rZln?}W3ab6@5pRBkL^A6
z&k~O;U@DoQvD{{DNl4R`l9WPm|9qMI4Egs<&h@&~+0H5a-p2oC%T#5pyXvklCVJ$Z
zVB8wKvP)*>lfVa$lcfyq>Sw7Rxhr_cGdw1kwOO&hQib8=VoQ?~7bDs_-d?`Ac=mpS
zvx`<-?|#|WYAMjnF6B|aBtK?;T-^Nm^J8O5`|3B!eBcZ?R`BD))~0lp3^UWo3m!4d
zRIL$WcQIi<)ROSbMZ@w>K@Gq7pWDeR;=XwQIGbSJvv`;MyOys7`y>06x0=5-&8k!8
zk*doVpLHQeA=Ik(>b(uNheLRe?t8FwThpSt^`cj%Fn;-08^d2)zg^U{%2?w~x0WHp
zn{KXvI|3s0$t-+V8=`0Xo3z^$&Zuc!Q*<-nZJVKbe>B_vM`!m<-rwC2UBs=vHuCf8
zLj7zZ$y<WH)t|R7KChm;Rk3#8ziXCzA8CJd*cv2k%l(e?T9)(5%>6TDN;J+X+ReKk
zwf@pskAufK_MBHg9wxD|j-l2gW`4!VJdfAYL=G;wExKU(dfs}b`i`dCHkYg=+QK@*
zCf%RAE`0HRx5ZnoAGMh<d)?LfPx#p9?77phbE?43DVri*Rv4Ex7fbrRJZ2akIyb@l
zQ}N98{CmzGoPW4?Q)AS!xr?8?W<USKIi+&{C-E;%v;MuXbrq^|&AqkzXwVKF7v93h
zs~on~D6;Z?)c9UMc^!M_ZT9-;odWw=Rd(tgTydG@<?78rSNX2a=YPQ{P&-*EbHOan
zUlZ><_|zE^c8zt;rjmCPvd`C4zL@rKN7C;nH(v_3KAIM@@1)(6kTr7l&UKzmw-*;G
z9n|n+3+>v$_oAV2(uDK#dgW6KF1h(tKUKavB}I_$SBK7lXML$ZCM|0|R=+D~@|yZ$
z)u!4apXlDGSyxlM&&q7beZEvKeD~^ADc8jkcvl{IY`j!Qvr1^grL`Wdzj!!#g4EyM
zDXUAp{m1&=1<n3c_gAa@wN17)Kj7pLSoLCtOH<{^ugz0_^0u4|xcT_fKGF9n9ZQ;6
z{_Fa?-Q4n{<9S2f0xg+4E4%hgx)Sy=t9olxW&O$@m&J`2)mtA5J$~|tXzfCe2d>*T
z_T@SMz7tj(Y-{m4PG<hxy1$3d+5Ad~yd4v|Z`miWEg5kIyt8&HJo?Sr@!?;n{cZ8N
zi?x4U{kivV=#0b_kG0~|@{O;mgxcJ_Q1mF{$l*2r7sq9r=D+!3Z=+*2_0=Egjd5)+
z--#6VE%JNIRL{ZhXUU$h-hNWZ?4Hm09qz7t+SiMgtg}78x?|z<)!9F{I$dHcYRGx0
zd5G!d&h1NoCwOtp`Xj+Dk@rwSsC2o!`mW3UC9PB3U3T@(T756VL%rgU=RB{IRyHy#
zxvZ9_Pk;XQ<|g?$o9xd%6*;V&Wqy9ip&49uc7<Z!wU#8cx1NuxpZ6<kdZ^U$cdb#Z
zMp3L<ReK|~vVXn4?mc^pt;Eq~xvB5Wvh=sP$M0Ed%Xn?UvuWEWYwx^el>GX*NyN%3
ztsPEptM2acPC9qCczJo=magUAmCH`8zr&jK=y6W&6lRrt>)RsoHmj%XSh6Jg-<LP1
zriI%^Iy)EiT@0<7xG8?lQh}}Y339e7lP_MllwGxWe}o?6-AXTkh!cr#+R6i-WnK^d
zJMD@^B-f3pOJ%064@-Ns`@Q;nhVZ36cAeYZ|FnLWJ@0bX?EL-OGcWIRXYP>uHt(2B
zvP13EAAfvvm+fp;UD<AXKJIFqpGp3O0LJU9UtM*q`~36lDfhg2Ps%Uc3{rWwY=UI{
z7AO9~v!xZ!_n1%FbSS(gZ^xR_iB7eX8&^k*WNX{hm0j_8u`@v4R()0au6Lpb%3nOW
za)0FyUaz|^E>FGfB)NXYjMuv*!hSwG8fJLcv`T05m)DlYo7cNK&0LVR=8Z$ObnYhs
zfnT*w8CnHl6EATu6`ftpRuQ~Zb`|e$J;{E}B=35`dBQWACe5()TJ$zFSC9R<=H^Xn
z3(mzDD;J)u70pl7+`k}0LiIz&yOKk9rN8cYy(9M2&XV~@xBImgFI!vF{pJ#j!}I-#
zYPTeJOm$EC6ccI8IkCJfiY0wZxcEb^cbfMPgh>9Lqt?V@a`fs7C2hlLkJu+ON#-AD
zm#x@1b)qouvHC9`9=6v9$1FH)HPK&hre<W>tt1!D8KQsYU+ovj_H6ijFrXl}q(fNI
zY_qjcUL#}3M7bwHoyj@H(?wZt-d4EXwV7Fd!ihu2Zy)6Ed!VCvQup<qSFV<OO^bFd
zYc<)vVUv-|4%YnT)!Dr+2TNZ~jdL_pzY*t9KJRCN%`~%f{p<GC=Ufn&usS)c-i>kg
zfs35?H|<jToOIpb0LSL46*K-h@$!Y{B$ss`*;~z8*md*++wl!OT_V>`TTZQiC-7{=
z`twWcwsq>t{yY(SiL0RUZeF>besSjVy-lx+I)nN0j;gLN6*~F%*1n*^-@iRpZg~8C
zcJJP2_v#MT?pz~Pn4qV9h?BowGjQ{HJ|E#C+wxk~?SCGHzs~<B#r@sNa^l^dI8LGL
z5BYU|+!uW#+q0P^>fUws@5nr&?^oIX@1gPhoD&XDFYn*;ZTjT($L~%~mP!aMX7hhs
z-Ic$E@!F0;M)TTPOc(F4Y?%~(Lht^&M!`_^mXIGBjsng{RI>^WlsHKje^5EiQlDF*
z{U$%d^N{(9r+Gq?4<wb^zB}2Q%NJJ8#t<H1yHboj{GH*wIgFD7Qn{oeV^*E!x^(*R
ze|ZK5hX4QH#Cqr7wh*v;9-s0(V8^oD7r8ebzX!b$tG>19_VJYhBDULHFRMgIdg}ds
z|Mbj+N6t&uSe#Qj@JxtZNHy@vggHO=<)8Rjf7-a*{bPxM`|%U!C#z(=-ttIR+3(gi
zzC~*JcVv^7IP+LJ&3VixvGYd7xhnB?&VGq~+rK2X{d@lO?A7hd%=7R3=gXbpe^kEu
z_S=Rwm5+KkyDP#u>NvzInS}&ucC5GF;_tJ0k!)Moa-p@;w_n$}oj6f!tB0G#+td>#
z_9u5mv}x9dy;U~*`gZsJxcu$;f}*v{tz@ryy~*-9x^PR+8HNaPw$<U0QkvTio%z4=
z*@yo74tryl7@av4@55y_YuUMLk;2zkhfZ}5jZ=@TdT0D#;_aJkwm~9u4>N4eexSZ_
z=c+<JPyJW7tQV}+D;GDr-EwATdy`c1&UYqlX9~CNUbWBE`h9(*K_$PVncw`%NW+qK
ziuF%7HQ%W`d?SDVfoYQuEn2r;Pp?A9dOur@m(1?p_iCR1H`^0^_T}_N2MiAUEjy&}
z^t0ZpuYZ*P9r?FZHS9u@j*>@$d!q3T=bJpw5{!FVvl8uloA|>_aymKA&ABJ0#PH93
zZOZQUTMUoN+<PjwzcEk{t!H7M?NhMfx3El(L%{~cg9l5Rlw(#rFuQX7_fpX_wOiQT
z64H%0rkb&IZvKC*wZNcjeXOG(+p&Z*EJYekbI(*8%>Eu=xK8rMhxdM48xK4)T`SXd
zVt>JLgL|#)TjxH@v~T&cA=-y|f!sYOvxf&w4mAfdoZ(ZoInwI(^y$@AziL(LO<#)o
zZTa;(LqIK4;Mo$#8*x%Cl^FuZnk~!frCKb(Vh>haO!&0u{))YR@2*B%W0wz5<Y|iU
z`kJHtxmd}-OLlQHpZp62r@sF(lNl<v{1#>`T2k0EsVP%7I%1MU`z+S9{E5anzvd{g
z9X`RfH!bm;v-|e=XFtMT+{jaG=dTZ6C$sAeH;d4do_4K$vKG((dVRBvTX$^g&rJKt
z++i-gHCgYN7d&a-k;Bk(t82gHJ?$SpDxAFQJI-xZv^p>I!bW<*=bVmn#=>*MGx{u*
ztOBZ@Ilc^4zZ_6?zm`42ws`T^Ps=`S`@mXPnd%qEap7Fu-{v>n(xO$CFIqC>gxhrM
zTPmX`ta;Lv(OOfIu`KaQ7=!*DDef2iC%7GzFN*p`7A^DQ4&|BmdyUl*=?K<835wHR
z3D;?g&0Z0fG%f1nORF;`YD{r)wr3O+O+2o6TNzw6^D`B`y*$$B?Ai5^lRn4(-)qt+
zBs2Z;8nf;b#|%!)+RMACf7Z-9T6?*!zbrm2=w5$OKOk9<Q<j-^k;}J>7S;YWZ#z~e
z%LPq;U3$}Pb*NOR@67hfkiO$rg&)0il-YamLhpax-UDwd7-t(+@vwc%{Jt#F<!~dH
zMl{FHGDfB3M6P>AQzn02q`PwUk3!+N-v@nKzFkQF$}#(O*!2}&J1&1*DY=)WzVFUL
z)_ac2zxEbhtM7cd=fU@PXGLaSKfFPHgV)St!SKKh>&!y8WM0eMl(|}K-6f4av&w1P
z9Al4H20it?W2bZ6X`Qz~+VaFLz1MG>$f-m=Sa)=~xl-NTM|IJY86L&W`MYqk#fK>>
z-EooY)bni?+3nGKY|;D4;KV1RoUD5{o?7M3(#bS;oOxXFjoMz%`pu5_tXNj0-F^`8
z&`PJRLuHNjiMHO;SG881U%kriyqQ?pn>};d*q&=fc~lFodmPNR|Nlz9n*Dob-(`M!
zx%5H(|9|t&>#=T9S;C}lmD+i2f%kz<55bfwAzMq%9k+9%s_raP*V$_~>A)`+o~7Hm
zqQa9|f_Qv)U*(i?Tyycb{i-?jFCS=_o80&k@s4TD(@@D}iFKQ^f2Dm5RdkK=>br1K
zzrD3((pxvro6EXx=FQ16``G3bxW=Too$FT0-`<AP3%!JmHmfR0>fhxL&sWZpoTup;
zukT(h<2dV^%j&etM~zMgZankJp?7wk>+$P5cFwc9rghHlQ@xk?hvZlOI++R;=jtUZ
z&Oy-+PDr8t+W&T#$bX*tR@Zi~DaYTalz9kFZb;RYy3plrzS4Q3{B_0X4U1WBDXsng
z``qJwZ)UVGO|@D%pX2(z_wDC@&MiLw{`lO+tL1E`>V7`^u)&nE*U7y1^>)?6o@;)#
ztN#!$o8@85bHyXxS(5SKFNMkVk6y6%u6upucirO4dKJy~NBytQ+xUO$^mke2cUdLB
zSQlR1d;e%eyR>;zSERy{2NvISB$Hb=r^Rw<WKCq{tbFdMx4N(A=C%zwD-17BFuAby
z)}~#B9ge!;_om-^7^KzCs+;-rENg7-!*5M7ouc2xuFZRV>Cml7(%jjtuerE()nBQ%
zZ8=o8h3$i5xcsbJD$CklXzS^((cQmuf!CUSdpCUZ2^U|npF`!z^`@1=b`Kx@VtMtk
z!%R@gsiMMgx|83>39gH-_m?`Zj+3wmzy0lpRg2S-6X(_>-<&*oiA^}~F6ov<Z@U(V
zmt4LfI#E4nz3h=#|B|~`UMo2l+$pubSG;)lUDo=N@(Hnl0j1ZLY)NxHeMPO~QlaxQ
zmj<JvIC<H3@;vAD{l0zcXG=eKyilW3hoj=b1EU}7It!BLNo+6wcKG32zrv@-MZ}}s
zY-c{1Z?K5_s9E6Kg$)4`rfyRm`(4eJFIael@94w+!-1LwyzS<S(epU#y~Rp91J9{)
zN*=tb7<8qrUU<rl_X}dST+qHdN$j}c(axn3)-o-#n#vA;a_L)n)BMQly9c~o)$g|5
z+U2<8Zhuwme&ub|N<EA0*b+X)UT<d&X$_Ze&hwXFu;Rmdqr{*47;@KK?v7gPC-N;Q
zq9b!phyUvww&~YApTtR&-0ICuv3<K>BiE$5Tc;N9U;gsBRMz|Y$ax%J{^qI)3vG&0
z=-eCi&&zn`^R<<IA~~;Bn_Y?vKHWPwyTjc*pZ~!GX_-HEcXC(%@9+P9kN5ojIeh2t
z?P<-wqNi2w^VZE;a+1X~u}N#*@0!2&Yud^ZUef|oj|1T`KX<!S-rS|u|6Ppn`R=#j
ztw&zJF0eYXz~}Sonn?lD8|3R-<<ymS$yQqMOfa5#MN2-sN5r0C?ZM`ck*NzV?A>`h
zDA6|jyF*pnqx|o;CtlC`x>x0uitYXH;WKsK6usLVd*l5Eom(${_{skJk$16e<3UD;
z=y2%?72ZZ~1(q}Tmz6%dmDK#TdWDwe-jnmWKVPmo@3wZ;y$LV=oqJThRO@Vaz|Q)2
z-ZvXIC(ibmR%L#D^`6<?ofoEb9jQ^|RrZ`J{QjAJa=X@~sXtf5rP^&0T3Ggj!T<Tv
z6s{WcIUPAA#jgF+q~^?fW%)OuIas!~u2*-qUy+o=C5NS~)sF*bOQ#kjm1;<?y!T#q
z?%eru^Y$Ez7jF)F8Ol0S=-%78e17M|yA;%3)VpunWWn%;WkVLnw6E8$>COKBe$Llj
zYYPNgX1)5bzN~w~!<JCzU7N#g%FH8zD;GWzSyi$$B025lj#TZH6Yi{-*E{QDQ{>eB
z79kgYoo<?y9XmOcYjfzVkguzC*i|QXrB_To8mZyPxxngm``IU#Dii85mTDb|)Q=FG
zBkm;{ov|{wzW4o<SB|V2^Eh}kbZswty$`mYp0?=QOzqiWkGJg0a1-4x*64oyMz!N&
z??n6QI_A&4pWa$yxAyvLZAF38t9~CSjhgOrR?RQ&;*@axg<4bB#eYAjdf)WghlaBe
zwHvPHcxQOt-^IV1BmdLJwuSFj|9^Qq|6uoK9={n^ck^%>?pwB{{;!vDUi8E*>(;D&
zsAZwDUY3bXyXW(__UVnHl_^&rRPN1_Vc(khL_jU+|0DA!RnqU2qt&KHCYSr&?kiM#
zoLY3iV@0*F*#))roX7u7>C=}!7g2TOyz$ifgKd`z%*=kuNZfw+`FqaFqgs1r&FfiI
z%)I@#-~!HVUa9Sc_uJ1leABIG_tOcH2tK|maZ%Z&>yMRJFS1@^c<S%_bss;N229}n
zDW$-4boEt-BV3MJ|6H9#*S+`_eEw~V=NrYqNQGaH7kryiqQCqOd{f@+r_XWe!On$U
zM>F=H$gTbM{Neh;2VdU1dEml7#s5Oi=|yshx?a;>&r26%``5^pZSn2-p*g=cw5ilL
z7&vdWFL@$t@gi+SMSJmXucHqlR;_D%Ry0wyxW_j;IQr15zY<D?*LozaCpNehzDk*u
zxnZI0pG0eqcvYU0)yI2HUHmuYKK--dPu$@(sW}(SFR*>Q6r;_rwyZVLgSEx-#i^|c
z^0qd2@{RYrH8_>vuhu6g+j;-Yr`s1polU(G>O(^&n40wTz6d-!H*lTNH0S51Dz+Mb
zG~6@K=t&Z9;mU)Td=Dm_%CX89+|<ZinX^?y^Tve&4)(U@J$bW?znM9IXSZanTC#M(
z!sD~|DH!C;XzDf8?%W{DDHPi&sdY_ddkT-r)0H||a~x(Le|baBZWe!zB$xHFe%;;1
z;!~OXCBD?#%)9F*=+?|IH_mwGO^sPe`?ntE^nZ6|_n+7;MIu?tPVV4ReX6--zviV7
zjc=Ztg>P)`n)`fB+^OBa`O?MB=a;T&X5*LIC(jw>JW0Z0`bYLBw>MR8m~-uG`Bf8Z
zGsEV$8&%VM@@5|5EDW4f8Y9N6bRp$T$;TqTAHwG!&M5UrDXRbTSbc}}#6!OR4X>i!
z9obxyC$>^pF;TsWS*clF>BN137unrMZuk8?@xEm8z8Bjs-za6a5OKEmxvRpvC@%WT
zA&WIkzb2hjx)$s)`G=pifW&V554YA%d+wfVadGj!-5u{mK1=y5pK*@yXLZSTiGKo&
zE-w#E?JFyaH|yazYrSQGQ@v;C(H~YPV%`Xx`^UAzvTW-*)w|LYKKW+r`}jXHvh7rV
ztZlO@RE1M!*$ZRV)4Kbj6!M-G&y#E}<TnnVZnOGA%54=jk0<>z+g{8U@!aUt#%u8C
z=@;e`xzjbw_WU_rn|VjAe9HwhH9g)WeF4enJdG2*LfR?u9=4@BX2_}roM@`wClNjW
z$z~bxGm%frf)|H=cX9I*Pg1ilyRp(@en3z03vPC4Zi&m;)xF=oEpD5;qU?mh@yZWk
za+W!{j`6eiZ|G)_Je)mg>hX#xFHRm(t~j&sRPv+HWTT?=Y<`wc2M-?ATp{feYb%#}
z=AYV^?P6<7w%=^oDPDN}a3|yP(?8m5p4Lz4Il%h3QH9@EO5ei#Q2mY$&7g~_9>3lQ
zm@0=bI%_^<mPqRf%|CKt`L=m_5C5=(nn-72z4Pyw3E1V=wFWI%ySIz=m1mYP`-_9N
zmU#jqZxuP1Y<o>**6)rJKX>r|-Z>9DmV{lho4RCrt%p>ROOeHsGaqKB{ku26T4npa
zgz)-z|HG_itTOMlSi!k<)im$wone0&Jihevd&KF9pNi-5)Y0Wy{L%2R?21%VpQpP{
z9o_fp;&PQZVdeP0lOFqAc<k-W=Pq$?*7^kbulc3iOrEy|GJc=#-mj-;Fa6H%>dWPd
zkETa=oYZ#I;qhlZvh>!>n51Luud<o0T^C~6@V|e1L;dW1f0Rl;a~1o~aPXXKAg8SM
z;L(&tidRb(t}_*8`%`VU=i#=}-kJQOYO`E){Su$>W><wSvOLVPE9{C|*7NlihY}=a
z&RJt|G~rw1+}+<^Z7&yZ`{LsMV|59C?bqj5zy9%icf>$?ZK&p%rwzX0rwZ@RIxgC-
z5xIk_a{Z^9QCqlE>KBW8X{Q#~eP3bSbnQhOTc6y`m2cn9yEJ#fvV-+0=6{;zzTeUJ
zf8|Tw3(Xfi&(;T3e)>558%N`*4aQ4X*-dZVndi(PZokPtdoIt_6*EHLq+XY6T#$T!
z)!nZtNiRjO9}P;|ziRKRC7xSzQ*RX-e2MqHvUa)Dw)Z@@_b&B+-%#AWp+5S5<?cF@
z)(fv5xJ5eW%`yMb^r_vb`pcE(%Xg1U-#nwzx<cmr)Mu;h*XeO&7`ORk<Ov*S*K3wi
zQ#-Ggl>GVBgEN!7w>vMGeRF2Q1(jZHY1h1(_Y1#CRK-o)=p^DOB7Xl+wZzd5J(c}V
zefJLg?vs6*WpQWwX5qIlSifEPcI`%Z{e#-AQ<7Ee)BT$^uH~0GQoNhRBd4M2=Za?r
zOW%0f`F;IzqjcMu&96@_vfE^SWo<@TfNsbGv!vBZ^)uM(h0i<p?%3J=BzEehdpF<2
zz7akoYn^iE_`cmae<p<Adwcq&MUk{|!MrxlK(Rf~GGl()J)U7?bf$93bWQG8OP)>q
z@c4s8z3~U@okmW^1wECQ4o9A7o4ju?`)ifR?Ij;(EOr!>=05!^`P<9)X)mvN?r1w_
zvgt?ZqU#wmJ7)TpZ+a4vsk3Ox)kO~ir>gjvMMnH+JaKr>sR|Y`iNN;KOP-FUCR&Y-
zN*`>(jE=pw;Xm~;kkh3_vr>8M4NI;m4>ARW6tum&P93j*{42}vqg>e2M}=R1*44!~
z-hcnKG4;g0&8GwUZ1(JA&tga|E#hBj>TXtOV=Fj&_PtG?J$|c7-TYcPE3I|KraeM7
z+FpDgm+j%$?9pQPU3ua$Pl?V1o14CAMe~wRZg}(W=hwQ%=!y@{DW?L$&d*=Pe%op7
zXOnwL53U{Bw*92})YtWY^ov-$_Ab99Bjonz<VyE1`%g1@KecO&)m7X3+O;#oW7|o?
z6f04m4LUljgE|_zO}<Z7Sj)<vQar6tLwehp8)lYvaz`&Klvl+mY??5=^w8`4{zsC_
z6rTU!3>1HSFlgOe%ZkN|Go#d5a$44y*-V!`asS*QM&{Hu_a9rn9&oz%qh7NA*#9r5
z7}xc7*Z)_#Q0?0qap%-`yJ~K`zN^ePS6+XoTb*y$zn0_7llPT@Vn>t&_T4e;UB|&>
z@OyWo(ZBD9-M<{R<7ryF$HMsftqXc08;v>sI(@Xas4{zWT;q%M)`>^%eEM-SC}poI
z|K~g5f<cz*!3Q|m4nNn7ojGq`5Xbf4s2S&{Dhf6CZ2NepY46KL_ufQ0h?}=F9nEoF
zmME}g&8*!L4UD-ff{Y%gryFi4_kMHdShcS4Kl``8Awz)51s*~vY7GB1JwLoIbWBxD
QQ4nMZbbVf!ewvv907nO<od5s;

delta 37
ucmccepZWYz<_%jONjLi~T5J_1{6s!OUGj4BfhWgU85nlC&Dj&k%m4sh+z^NW

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 7a83ffd36d74..0108214a56ee 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -42,7 +42,7 @@
 
 let
   version = "2.32";
-  patchSuffix = "-40";
+  patchSuffix = "-46";
   sha256 = "0di848ibffrnwq7g2dvgqrnn4xqhj3h96csn69q4da51ymafl9qn";
 in
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.32/master && git describe
-          glibc-2.32-40-g778b8d3786
+          glibc-2.32-46-g1799ac8eab
           $ git show --minimal --reverse glibc-2.32.. | gzip -9n --rsyncable - > 2.32-master.patch.gz
 
          To compare the archive contents zdiff can be used.

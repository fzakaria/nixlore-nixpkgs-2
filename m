From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-62 -> 2.33-71
Date: Thu, 20 Jan 2022 12:41:07 +0000
Message-ID: <155866.patch.8fd73939cce2@nixpkgs.nixlore.dev>
In-Reply-To: <155866@nixpkgs.nixlore.dev>
References: <155866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155866/commits/8fd73939cce2d5c8dccf31745485682c7411e422
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sourceware.org/bugzilla/show_bug.cgi?id=22542
https://nvd.nist.gov/vuln/detail/CVE-2022-23219

https://sourceware.org/bugzilla/show_bug.cgi?id=28768
https://nvd.nist.gov/vuln/detail/CVE-2022-23218
(cherry picked from commit 8dd2546e75caa3cefb147a4443eac68019d4d988)
---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 69704 -> 78002 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index aecf1550feffdb6cce55dad4088b4f6f0fe6dbae..fd78d3a5e8a86a00658b8049fb2ec5bf76a09e0f 100644
GIT binary patch
delta 8877
zcmX@HfMwG|mWC~iVSM#VVzcvan~D6rQ?JMpF@3>Cr6B+9M>ibc-Ic`q>{zaOj&6+C
zBAJDC2RBXH_WSd0ey>GuEj~sq@DT1?bmaP8mG=)VE4u!*o|AdV(b&b=_+4PdUe}O<
z6%#6%By=}qOpUvHv8~Eq-7)(}&BF4GJ|@#!GFP<AHXr%Pns<0IpG>R6&3b9`=o@d3
znJS-Odtfj3XP(1OJDF>;QnyLPpSoDG`CFQeO;ub|*PeY=x%=gHMDMJe{;c$f9mne~
zBXi3SF^r<8W=t<^im2DfZ!NtXrcx`#ZE$6Et*UvE_uMki%&U5NS$DGHj04?n1X|rv
zj1nzAFk{Q5o~${%*$001Ec&c9m2-c6AjhVsMjBZ&uH8~%&yQTUM*DbXxPqPag@2rz
z7bn|&w?BV-E@#Hk$+pY?tiSRp>gCGfmw#f<X=hx0zB>QQ>DW0n{H$B1yjwiOLy=ij
zV`7(+o1>o1!lZ>M_MY8`#N+guoVQj<X9R_RfB7);tdFhx#|JwaI(NQ)7PsWF#i@`2
ziO=;v^5%Uv?ti~5okg_p{_!^Z86FQ3ejd$S5G!|9;NfmB4r4DRhV^a+l{Rr}mv4Ab
z`A6bepAI9#y&4M{mxC2GNu10Fu5SDKkT1>R$J?Y2)@55izPKx(`EYLN{f}H5rhj)>
z_28Z34D}QDU!D1IC643bJ(=p=k#VtmmcE(ezEZg>Or(C{#v_Rw$DF^HzB?K?sbZ0Q
z<zEx`%{q_nT+bA2+4zS2?$1RFS1muc^EFRG#X*VMeP`-gryiZF-tF;E*I^Cks<!P<
z@*hqUd}i$WRVGwOy?Dl^r_wnUA}dVhNblImw(P;vgoJ*pUDKT0Ba?YHFZ?wj@gn~c
zG0w6pHrHmZPt_~k|GvK3%2o2A#^l6BIuk|G?kL;1>{ReLu$)ct%gK!YQ#z&`NPe*)
zC1&bQyV9^#rVkP_pZBd&=h&N&XMbs*4A1?Yy+%*>2s@S>)ArT=SNPgdr0DqeBU;jD
z)-882IA68IWp(xxGxLdlI~rSmul#koC@Sq~)vv1+)6SnQcGrE@DaX-2tNwDx4&i`C
z<s(XIWy~Sd_PU()vQg+`;M(wRuWDcKJ>RKo@0_u_lVa~Tq4DVRXFOM9?wieevtx0W
zLT{(#Yu49M8*0)tcYk-DD6>py;r=Tk`5l}IN9*2sT>m`x@k9CgxR_S;J1l?L>sXka
zHazpPyOvsJ6jlDS?u&Sg_r-^bs~Hy8hnaC*lG(G(N^8d&<<GTYrm+b(=jD~XJZcpE
z#K6SvZix4aCt81hHY_=P{%dZm?1ZAQ1Z9~C8=~&lY-9=6zq*Gl`RCLJUCUZ`brs}!
zrJA-pI#;-bv*VU~@#k&xrg2vsOxag(Z^5y2*7^eur^PFt$uBR+_A&fDUuNrr*h>n0
zqG#%b7kexVeDytfe?X>Sm7-jhw~}mUK*jHvhk9D&`ThIEPw)P|((R9`<NFzzN7$a!
zO=Q*L-QHQUPyKtl!Li@-RamX~5AXdjx#?Z>?jO9f|J{<DJ2{6XYUTIE2d5?*b{ie#
znD=Q<q|a3;_dgp=!(PAob+i4a;4zcktL4u~{48+!KCk}9cc0~1@>y-|pC^~Ux?3n3
zv*v}~XNH4Ye)Q*?tn+PE>RoIiW+hnb-x~KSQ~z^Nyx0o&nGY1B{3}kDbIpm<d*+g_
zl_X-p+Y*`PF?;oEZy{UNNk5Op2wUz<R8W?xF5qnYpmbe=UBy+YILFMdsb6~A_NX%^
ziHEeFN9-1Ue)een)7`-ao}ce&XS{!T^XF6UFJ|h`zGS#fo8kX=q54^#?CF&cz1D{>
z-S=<>lYNtf<Ro*qXorog+p4zoMOe%;y~gg=YToa(@bbQ%Lo!xOqCbRIo_lD1`bC-i
z<$(9;r>kNzT7^HodT}IfkBQulWxT&u<)v^Q)Vy%!%sqXX{)s}<7An;zS8;CMpV;|B
zPOtW@wabUuem8rod2d!YbKjf$H8-j!`{33kOEX(rUU%sQgu4aYy7;1rUp47XiCdca
z-(}(5#?Cjh{)p>*el>HQ)lJLY{vi@-jvNw?KeYH*+&k1Q81?tgv=zF(B`*V*svJ{)
zyv<uLe)*k=*~O367Z$(DGTv-^sQv<vd)}#hMx)|e7gaUWmp%IRaFu@dHdgcBG2!BK
zcOO-HC$P)#nuOa4y_2)=s($~m?Dx|cxepFAc~T~(N?o(r@M_Y`E+zY^1`DT56xcca
znO4Ks$P$K|QSBNfcRkpHx_neG9)95@DQs)-?|bqOr<cd&dw)C)e(_ODeU*YlX-)5(
zdd~m14zFFj>i84!;HwNJ{}mIyyI=ES-(1lr_%3Yj0=2@Ex-*WqG}eh^J$$SDLnD<b
zG2p0Xe}Q&XnN3B#<HBk4-k*MPgn|2_)uzU?VXKtXa^e?Vp7m0ar$er$vqXCt%MGbC
z3;z2XcXd3wd4%oM?sS0<=ZsI~xO3*c_PczFQ^%zKkAPM0>nc~KIt~4nJ=JO(<{n<Q
z{r<k}FIQQ(*EGI%RJgk*rvJ9fwCv}GJA<}cKb~ZMW4`47dRH%*ilgg{?o4JZj#w09
zbHmf+^Jd-5G?p(6&s!8lB-_@{H>|%cyDXt*?K0QNzs^kj9lTBc`;zW&7W*ykaUP%f
z|E<SqzN)jeE8o_KPpnfA>t>L2N%LysyL6-PwLJp^!~g$pV!iWkISANYj!#@UT|n@W
zYTrSZ&aPQuZxu7AZVTd{x@PNjHW34k*<1enK9{`rMz+kwc{^3o_P#%U=FPk3`Fii9
zKD}Rd?|Sd|)VU>fA*-(k&p7c_@RH=8(-JeyUbH{6kPW^2?Z(tquRhjadKu;ZW(8Bc
zf1v)Ao)}%T8y<>E&Ee7~Q#M+z@Vds=t7t3pJ?%V$_8pd%TBD%4H{B)z*FOeylt?Is
zc2CG+5LCL}|G%4YTUO|<Ct*jkBc@t@V$M8QGbJanLvh8o!?|t~CVp~Q==!&Iwl?eS
z+mdhQlwYttFLbx{#fEZAiMYb1`tqB{1N-BCF81IFvKOm+(j2;W3Qv>AuXzn|T#FR=
zYTmDUY3!oR6|gNf&sb=2*@S8HCw2*)$!huX?mF|#RSLcBVk!sxR!w9mGhk%+@az7M
za?=BBuR?@B_a*Ybu{UMm{bo?Pe&?csW|N)!>zj`9-<^BvX^mrif{$IBy`24j73TVk
z|8lZt9^YO+`Tcx3b$)pXfdwZg#4fW-W51E0=6qLc)n^|=ZBaS1i85NBUwq?b>9<V!
z_F~cfB6s({&)!WwuRrG$&&#azMxQ9xvu0+Gl};`@x~AR1?#5@&WZohRuc=km`xXRp
zaM|8lpx<bGr|Seq7t7hZr5j#85%2mgP;)OypkD9I%RBRSvcGyg=dttpSHHjQIWwz;
zODIg3O=-?S6+a`UjUO!4yS#0yeACr!9)+eIuj<%%>5ky7Os_A$H*|k*HwxUhck=e2
zti8FdlirGbY2n@$y}<rgYI}cWdQG>vq7|o3``=v-?Xy$ML+XRK#OKRA7G&Dw5dSLM
ziYN3&yyU0)7k-nI<|^FbG3!4ulf`rO`3=!8r%YeOy({}5^E&Zg&fK!{(|(GWHM(fe
zUHQp<<Et4{cAn&U_GnwciOVaWi~Wy2Z5elb$*LP`9c|Z6<~eNrEK5W>Lg(qT$n6Io
z7oFbp!7<)jPWbA^XQHcE+79*4)CgYgaxIu^zrln(A9b5u45r!ETfaOSy?h>1X28>L
z{_Mfej9Qj9EuGr5^#1-DCx-6_ccwo*@9w9&zVB#WbLGpOTKhgl*(7X9jZa-DqFQm=
zVEOb(JU!Wecg7Si+&00N&o5=Ny1_Tjp1Tam&8}0|=G-y;DYKPXyXv7nG*9_*H#rFW
z)qdpZp=c|bc;TS4LcLtmt~T9jy)_43oZtR=qx`EhR$1HKM(?igF@Jq~=0RrXuz=}*
z`5kJlCT01kA9yhT@U-?vi4!w(zOMB<na1`@`)W&z;q<kSm=$so{Ft8UT0c7AAYbyb
zHH`hiRwl0VuW#>M7$2Rr)vRRG(x+nDGnkz-t_0l*KfY<jil)sIFFP4Ls{fWYcmMA>
zi3^xk>J@HlT5%(+-S_15-=X`tS8=e&NwSLV`J1WHQ)u<n;negcYCZ=yZay~C^Vuwq
zB<rX7N1tB&f9yuV>K(?en-#u3nf*nvpZ#vkmydS;#2Pm(J@Jb5$}2f%h5el0xdN}9
zZnY76>2t$4@qCNzd|}!5DNasIC%ZJR)vueY^7r<Eu9iI}J6iOfn>l!IdV8dRt?ST1
zKfb@;+3I!$JZaQ>$|za#VurX8@BOQ3^R_!3F?$gjsAuWKuW*SQ7P6K3x8214@BXbB
zq3yB6CFR7!Tyt0H;~u?RA0H?ZkI><1lHrprPxYQK$F*nC{o4E0#UBK6PX^uQt>3`P
z<E`{u;l9j!^Y?eMcYTwYH}}vPi$z_2d&T>|hTRGOvT>TB<B`d7#g~`GYZnV#cHNz2
zw$sA?--ms5{3ms!u3ib&eCD<%e)FXI%Dke=ghwY2rdS#-uWSC_E@9o!z`SO6VDrJ3
z-`7Z9?$+0T6>d7gvAxV_@46`t@AXR*4+p5!v%ftium0#*ib<@bl3k`;j>~5?H={HE
z7&k4S&K@r)sCuc=`9Y%fqFZtHp(~$mTxuB7Y!H3?INzcR&r`MjXn3tYb+*~0RM@`P
zHDu$QP9?#_GpjcJI^43+%lv50Gh_X`+wXbhn@_nJI-|WU<i_@H%k4kDeDh-$R1enK
zQgkOcadLfx#D+G_m+mVq!@uotV_1>7rZOx3wC~0BCT7v6bT+1RWS?Ge+x55RTzkiW
zGZ7&yfik;o5<O>$B}y#w6j8JDZa%~tB*!^VtZ{eatt%_MWYxcMnW&}j+#Q$u%JZUh
zUCWd__Ydd0U+=D7+z^u1utYXgs_u%M*6xgyrt4R?p4z8Ze>6h$*h2eX?Wb-k^G*mA
z5HXs3agyg$qn;eoEvb%i3k{h|`WL>Joms!!dbZuO)sq`0Xq{z}Ro^35my@iuuBa}4
zbD7_aCEKiPO4Ke$Cu?t2ZJD+F^U*hX$I>fSSc(g=Dm<_`T5@E&!|9}L4jNmg8qEqh
z8FwP-#^zI*NAq7VzkaB`AoFXSU;c^M@cCRvgQRDkP@8msU*DJGzoc8;A;ZwDgi|i7
z*BUP1aSLTS)upe&eZ<sxR%%SwbnErmD`meobKIKcu^>3XX?wM2!zVd6fpsUD?R%c=
zXIv9`I9>gC{_$&@`_=8^7!qt-*QY-}{=VOS#e{uJUW#eS`Mufg_;=ll@AX-iK1lhu
zSe}vRHqN<t*!QzGSA3i2%76nk>UkcG7exIoRqtK)eV5R7E#3U*v-;+|EDk(W#K)p`
zgz?q!JwB82uAR<{o%?lD^<1ATj|#K)HvKm`l{k6V;bli2UCyaguYB^{C$F#j=G32!
z5@kB-*S211`Y_w_gZrE#$)+w-4xbKPQvWyf*uT{`p9GW{2fZn34PW&rcgY2ty|0-r
zn9h4}`-6l1-xC?;OT%w6pSdcseV?-LEA#!63}P5l7A#T{%-MI%yHD%l^YBM{+4m)q
z(gV7=e^<v%G!_uC`Cl=^_n+lXi>AYuf8MNI%^~^HihE+FkHh>;9@g8BneWdGSEymW
zsx#+Ny;^#Ez5RvlKc*<X*t^j2sG<S$Y6X^F1>U(|Wo|3(Qg+Gy5&p_8W!jF3j!da~
zmuv(JMMVw$TjaY==rhU3b~LZ>nq<)LqS>_QVQ|R%m>2#n^KZXS$<%xA9oWisds~KY
z+}7T*@3-T={Xd?Wz1k$L@__U8uT6KlZRU$A_8&I*R#D%2Y)hV^*7^Rh;Dwiia#Nl1
zV+~&_E9?6lI^dgVU9fr&$LS-l@AHLyTCjcnq+D*c_A1epH(Y|I<}a3wGUooZdEr09
zOA~w7Sfz=0&D=MIJK{?3`kuVo7vxz>T)J--<#~6P{Pj+stzw^CD|o{^_4z@bCF`s7
zFPlmPNd=~~$46z=t4B;R|Gs0Nr|TB88sUXv{?D4eN2t35`@ffX!Qn0y(5BUrdF8?D
z?5X^Z@>gG7|H*Y?{6QD>^nIpZAMTTCJNH?sCew6n=7xV08$4dvW$>=a?-Y99$S#+5
z=HMLx-nVJROL8M(zP%OFxMJ=-`>y%S@ZZ0dT{>g*D0R*;&lsBtf&1#$zg=deo6&8U
zzT@D+7yT)TY*$~(-cw5W(#^xm_+u6GyA+$`g!eBxR-Fm_{as}1%8ZX!;ul@q@3Q#+
z`b8IGw-!k)&0Df2TCl_}bmI0foi0ajm1Pd~n_UZQ-HT7ZQLvaCr*pDoVi^CFRqK|D
zI4}n&?@*rLy|ssDrF-&^q9=V)&+2{jb;~L*h~%w1wQ7ZD^y<Y?vM-`}KZ;Dt?4HZ#
z-`8&!lW@<HS%NoW%HEw{mQVPTHAkAIi+9Ei<<z$m-E#HYRy8s7tv{nZdBG#q=Yb(l
z7`vUtL{dduCO+SEMEmmEBLOeGITNmW=^mJux95D=<U{q_|FFE7;_}<lZ(XghX;|E;
z`f1<IkMeB(8N?B(cYW2i?Cc#|PrrFR|40enY<|&0=4#D3Stlm(UQC%ZPorQ{o9O+V
zS5d9Ir^($jza@Gx=vmIU-Iq6)+s~It&2anH_CRn~yI}g{cLrK|rg>9e=m$h8#UFZj
z>gI{?Tm7p%Sn?*ZDEe2tST5(SwO=bJPT|&Cn;jGDH@EW&2~NB5N;f*K^Q|<OX2+f6
zK)s~t)_ndof{SKPyq`bkM&^RtMK^YOsz01EXX~Yn(^q9|(2_a#vE66V1*uyz-li`|
z)L+yy|Kbn-zHLeFy@Brk|L=StRCi_8yqK#CbT{j*{g%U$6CnJp=jt}yqnoD&XurO*
zlv8DIriPS2*op=9)}`|oeMxG)wII;l@)?U|&t#qt;i75Mtr_2P`h*3RW(xIb=~dcZ
zmE3o+Y_gB}W_k6=i!X0icYhw)mRKmtDZl7~z_%GILss>F4el#>P=C5HtKi})ZeBKf
z9=267QnE@Dj`IGx9d`UvXW0wu)1RL5ZZW=dxqm}C?}i;)&D-*~EUka{m*IYiX)Z(O
zi(T2rw2V_<Y+bkK?%4p(uL*g_xGtPnxHQ2|(u$#R>&7j!R@6y7l&NJsZZ}gx?)ITb
z=HJKW*<3sKIaPUI?~I_DDw)G4FS@GVn5@Jv8GC2i%^DBAou79f<){#@t@(d!iK=Sj
zh0_zi$~4bD^Xz6q1LJIi(m(6G57ysH)4Z|&c+iIOXs)t!%^Q2Y58kV?x;0ye_4mf5
z8-nlq$8&9q;xf}^RXO@Z-GSk~ly%l`OSxCFPi_1w6PWq$Xq9!hEDcridRQe_KKa7w
zWW5^s8KQ?DaNBt^ZQDHU)NTGtwPJSbmU_uePSgK?IC_%h(~S0aId5N>Z`v{Oa``LW
z`jyQ~pPZ?cVt=WbxrI;UPO9tKsru{e9=mP)V=NL9%5h);Pf!E*&hU*E-(wHt2fk2U
z^I@{hiXi)=5$|7%hHMQwRmhT7#Ob~M){*t+)wkQ#&si7h|Ci58E<0NF{HkSIHv@vN
z&Qr10Uj1+RFEyDB4G$Ywt(R3+RAsTgUhT7X!5^dg#ZQV}|4pmCx1E>u;?@s03lkRW
z)=mu9zSucWucL3jonwjnqdoh2el|L{_W#(>v8(@!L4ssoMDV7l_{&<qEY@-{y01G?
z81Or&Dp2)O+$Zx_+t?Nq&OP!#@oDz~{_{%%f4~}O(fP9tME+?9%57V=RCIca!}fOH
zt0tM3>X)o~tCxSU;o>gVrb%m})!*)aACqI?m+|t}@qJ5F8I$F2AOH4UwtgF%)~zL;
zb1t4|{mUQP(9yi_n5|OHT{oM{Gs=GceDnI}(W@^$l<&PKbae@XfLC4br;Pf%4f|!*
zosB=c!sL&4i+tVADOZ`yKZdsnZ2fzt^k{?g{l68H*-U?R)I0J$T9%{{c7ek<Eo$9U
z`_3t^Hx%){_q@jY)4)l;r-JRj%eCChgF#P%0-M9d=ik%xdap0Fmec2vkfPd?65WF(
z+PMv{o<>b&>=pRRdCYl#P=3au6>BAQ+2!Y$Xv&nnK2RZh@9=N0%<`*@(TCSXMs*ih
zTHIa6CB|L+`Rd>P{Rirwdsct-o5XDW(QZ=netEAV7Gp!-=PPHkIeYL;-R4>JqkN*w
z*(K-H%zvrRKL7E~`6Wk<Ge1ULV)`}xtVv1XqyGzxS4@wV-QH=g<lPx&bG%38{f2$3
z1ZrP=VZ8S&V*Sm%VId!#IIr_tFHAE3@GUWMdvkMMd1No2eWJB}a!#3BaJ@O-*Yw%{
zoNx5Ff0W$pvm{tjq><yV!uQP)PYgPbP2Tc3#!uON9_K^$zz+eDC%g;9HMn1%cgw4>
znmxa2^YY29SA-^5-<q&Wa*}pliBja*si#l39CkQ*;v~n!V^W`jA76BSEj=fp-~7U-
zx;uT+j2c2bXRfX0Jyf!Ud8fb6rG>tE^#%nmN-czbdEML=rv2(;A?LX&AI5GC%fJ8L
z_^e-k^-@pE&3li!D;~a?5H!O|_KJW(3gfEyNn%TTLr-#lUa&Rl(DK9YCfsG5(SPaY
z`j(kaS_U&;u2xaqqrJ`RWv9!_T}6{R*QU7NKJ=t4@cIP>;o}Bee`il&{Uh{)a~1dG
zBEzL2^<kT0LM4(ljT4`q2&`gX%Q3sLAXwR<`;dWy=Ek-Or+ED=FRt;_E(lNWlw-Vk
zgQaSP>ZY*1kf*xdPqs|^A!FVdSoFu$B4j=%-)f7zkP0`ZGiix;`P0tNb?f!zjB4Bc
zwWIunP`=EyiFrJa1xga69xUm;6Up%3)^vein~U{azWR#`m-t9<P1XofdT=^)?>;y4
z?fVrqySD`#_FCO&_ADp+-iFq|Eybo6g&zd$sc3n=LRKSR?6+~a5_|NMmECr08SYR0
zJyHC`f$pPMv@h-Kuqj`3^reQr=BXPC>uWksP36jO=y9CgQ1!&>ir|g3?n55QYXhqH
z-aV0e(TeBl(zVBT*5A1Bf7R5qw;yNl%vp4D5red)*LT)gF`he}1a6cR^IR2F`IWeJ
z;@9mLk4Lw}$JZ}kZ60CE(|+hkdB=&FQ!dJQzEwJI@K>WqIb<GRZRC%*C=UD6i)^^d
z4+iWuoax|u-apF!*6C;S3XBbH8{O=C_g<N5mT_zLk-E?`dToyv`+W(lfAN_qoc;b^
zX3(J1oY>spM;-$I&iw0|xaxM3@Qn_ErfJu9uGn7vbmh@qrQda@PH@o`)H(3g=Jmhd
zUvKYWb-D9*LAKFl<I9)tUcPKxS@my5lgu^g@7q5M=0wbN(ODt0MYe{m$zXfO;vbw>
z_Ln|R30?A3_*<#O5=Z6t`!;2<NFT3XrgBqdK8xx7lmCnla~x`MuFjcY;LiUhhc)Hb
zlZcC*T}OkbTwc(#xn%M8GtV<wDqb&o*!IFGesZ&6wqob`Noh^L8Z}-Q=f>J{J1+`Y
z)DqkB|4YNU2VdU2_@3{3KIp-W-qK>Ggj6^C-e=!mUOKzC)GXuZnX31tS8RK%T*a@w
zTT*}Z)M5qivR%91ChTSSSrX<wF~054K9R1b`6Y_N`cbD<Yc>=HbKT6ou~nS+X6wS}
zS#wV>Y<$er^pUB)sN`^S$luQ*USU`D9Yf!)e06Y5RCCdzhIOp*p>}yi`SGE=y6>Md
zGj9BKq%{3xwu<4y1)C+s7bebP?5M8%^!@6Gi~?2p`h!QNA6_r+d}pm-sKT%Lttql^
zOBR`&UbI5^&9cM@71#Xb!fiKK+<)JH;NFtNY3h!jf}bZW-yHpweTC4kX&2)z+`G;D
z#dhYlZ@LF1HphG3jGkrgzxYYwy7u-7v)+gZEt9I#GYn4<e<ytI;kgZK_AU_KwP6jb
zT%S4r&XTv+7^T-p*RRQ3#ISqn!`4-)k0Y3#H6^k&DSfl`Pn$DC`umcjk9#J`R@k0Z
z@A<Qm^ZtQLT^<it%zkvtE|G)rj-S_y6u#czE9Lzn)0~A^j|nGu+1o46IhWh^;OQog
ztRulCjVBUb92R6!lNVnirFT)S;>d;hYdn>c<0aOwxcmP_Z}ie^H!0ux%Z+jA`}&t(
z-hG_iuSjp^*@Gvm&gj<Ly~t-gAU@xxb+_6<3*HqAvodA*PaKp!^QSSmQ0Za#%Bz+^
zMyoDo{wkUqR5{tHyD0X+5u5H4A6%DBd|ddc*zmf`>4$DLHDdgIZ1H}N9#6i!_<ef#
z$Lq<HH#mRDyy&oB&#ox`RNcYc^&IsAS+9jT%pX}@{2s7F_I|I^lle=0uRYjam3?pO
zYdMV!zfX=udG}wmu=pe_^b-E^_(uH6A1eKq^H22buUhn5-y-hu#hAJ3*UxY8pK2d1
z{NuCvgeARu#5ZVU?w{ROd4<n<ah}jSw!KO|zbd!OmL6RAs`c-J>+kfQo_3gd?wHQr
zE$`}o@TV+vWO!+!ziY>ZEtfUC7j2ME`R5e8>V&rUOGVkAZGYWZ)VS)u|0wBPGUw;3
z`j1DfH&ry2Kaw*0I{o(y20`hjld6U3b982@bUi$hwBm)h+lz%Sj`yFM_UJ(FpA9nt
zMV3{1nC;(qhbQ&Oiaj+MVJejpHzha&6XbaFIOX=}nbeoA^PL|bn)7W#@s(TtTMjS&
zF)`zz>7veFL%E*qoKMTnFlC2bVVWyb()7(B@N(=t`zdcU-yABw!lif4>%{lulEW`c
ztkRkVgPUJ5@Z77I_kMOr?EBZ(w+Y<alfA3$vUSy$s`FFc+W9fgRCGIP6Ju5D6mIcM
zX!4)V%JZMY4JGVy>W@3TK7R7et(2XIbe73jPP+8r{ptAT#okUnt$lm}TM}4}WVXsL
z|G9QmyyG$h_LgPEAH2SQP+{rfdVk-3Tdr>S?Y@{?6DKc*eQ70a4}LK!%`|6Ueky#@
z4BdYr(pQ(TZxr1xW!|bDEP7UT`Kr0vS3ay2ni+j))$fUm!;%E1{bBX3-<bF6)z$L*
zeZTMSy<O&d<*mZ=sQUWn8|J;8vG@Njl~c!-&R%mR=CtDM6K4OPvt0{3W>IL9Xp*<h
z;y3fpmP;!x^72MVbNg7hCa#iPy31(k^2v8Xd7d1acG@L@;pRErzrKst&1`zQ<958}
zq5Pg6wj+POx-ZSTus^*^Q1DhV+k5Vw`tPb0x7wdt9-p=)F#cJSML<ZIE&H1Twww|6
zWlOXlhw&Xw`82yd$Tzc4dFj#;KfSx5OgWu1Su?G+Z)b^3z1TbR`>TMpE4J(tEqU{0
z`knia4j%pfS$qG~rG|;Tn{1ZNo5S$?s@Y2S&;@)U*DrQ|jrtqx^G)>P;;miB-R_$|
zdq0b<K5XN4lMR;Hxl?;@?8;3$^gQRJ%GzzOXGqsrP4?x~&N}RLVRGBcwcF-?YDoy!
zO!VODV`=+1*)>z2=~TLQgV?mQXT8o=6dpNMF?o+$<=%$Wp2>5I`v0?oYLh9kj(kjt
zJT{-X^W=UsiQj*~-4prPE!k#<Z_myB-qBG}39Nf1>p7>q+hX19a8;|laK@fC9m$E;
zN^ZzmA8EQ#FkOCvr$!~C>)k!}_nxJ1yEE1BXsep`rjrrJ{Z-~2Jy3nd;FIm`2CI-C
z4k^OdPdrR|w|VpPQ*mEPma%?6cl1nKR$<-6dv82%#clXu{cY8=B%OxlFUO7)wIw}#
zIPuNluMezsj_uics(xzV!}DdET2H1p7Dm5|smwOH_SbR2tdzg(F)NL1zgRO|?YW?v
z=J4^0=f!QT=M-d$1m+)%G>S}^{QLDG<1Lp~+;&R$IG@2V^Hh_bMX{RHq2*a|j#KJi
zFElwH6n%?zrPMETzwG^PtuMoBXP2{H4$W5hwEN;JyB|8qm$jGNUvnX}o;k?OHFR=&
z!q*3Pjh1p8uuk_&j}w0~S+S<BdCmt`P&k&xdUG8z5Qwerext)u%@n)i!qoN+QCzI1
zN}}uY@BK02+@-zL+1Y63p32WBmT;E@iTst<Ts~usuBE)+@vX1gA5Qi*nv?ITdVh-7
z(#De(8_p>#n#)jgj`Ql3;%a-f`o9aLq)H+gjjyI;+?`NzG={Zq(}EQ(GL41Ou`7P?
z|Go9)-=jl1(+}%NJ=$9F#nInUZ;8puuamrLE^e5ze_q<Ir7J(~tNnUN@=$2LWt!yj
zQw-t9bW&fw{vEpXkK?j)!F88}!(Z9;CBK_1`O5ez{|OP_eI+%!)Kqp9O*{2?+T4X2
oic;1ZFXAFuUtYd(v||2oL;KwFMwc>6hdRb-N7nbq`>-$o0NQU-)&Kwi

delta 513
zcmdn=kmbYzmWC~iVSM$yv9a0B1|qfZ_MZsOTqt~*b?pZ8@EbSSTz603J0;?5*o$3@
zw449_y4x?Id+yryTSr#^JaA`rbrIjZMf>%)IdN$Q8an>G?(mi`@Zd_PXPgOJ4onZO
z`g+Ou>pZunYh6DNz0t7X4#_UQu;#@qm;X%LA9}L)1ufVkbv^n<-s4#lpRcVyvX{NC
zEp_1=hWT^OgzcSHWOn!1y`J{tQ>QObI)C!aUi+Gr3!ap0=~w>d*r8pvbL)Y9Oj=V6
z^&eX&{av_M^jq(1k1A8K1dFM)y4#Dqd&^F)ySjVF%8$VXXI$C}7MW~u77;BzG-J!9
zHCZvz*BbuyEc>iA)pvg&*QG+q8NxfZ=1#0{Ha$Jn^z95&-bb66-wEwm%sKzJ{gb?O
zCbz;{#i#5q9_NpJbF{nSwyc)K)!m<_*ZnzuvRrrJ(r%8UE@xsgm!_(nwF%hyWhvj%
zdG6h3W<<Yy9>ja~)!K!gzW37)zmD>^b^rL_LPPSq%AN8ei4r+mrH<L$+gdrZa!>Sp
z!H^@h@=>M#5|kR7KXku7u%pLL@L{wbhq0FuL%*g)|Kv~A{EX)-c=joKGaSg;7j?Ap
zR?afrM1~*Nd+nwyIQSz`(*9w{?Ir8Am$Znds?;#wKg~TsOGCD$lIi!_lRV{LojR&?
d@0Iwfoi?2*yx7O%v5Vk8hQL~(Y>peu3;>ja1Zn^P

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 1bc5bf08ee46..7cf5f8c536bc 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -44,7 +44,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-62";
+  patchSuffix = "-71";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-62-gc493f6a0e4
+          glibc-2.33-71-gac148bdd88
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.

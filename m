From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nerdfonts: 2.3.0 -> 2.3.2
Date: Mon, 23 Jan 2023 18:39:38 +0000
Message-ID: <212292.patch.b8a5c8d32d1a@nixpkgs.nixlore.dev>
In-Reply-To: <212292@nixpkgs.nixlore.dev>
References: <212292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212292/commits/b8a5c8d32d1ab89e93f7054b2e81c42ffd8d5fc0
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerdfonts/shas.nix    | 106 +++++++++++++-------------
 pkgs/data/fonts/nerdfonts/version.nix |   2 +-
 2 files changed, 54 insertions(+), 54 deletions(-)

diff --git a/pkgs/data/fonts/nerdfonts/shas.nix b/pkgs/data/fonts/nerdfonts/shas.nix
index e7ea24935d97..c677803515bc 100644
--- a/pkgs/data/fonts/nerdfonts/shas.nix
+++ b/pkgs/data/fonts/nerdfonts/shas.nix
@@ -1,55 +1,55 @@
 {
-  "3270" = "1icrqgi7i7cf4jhgpdymv2mkvwh5lgx6yfbs3lrj6jxyhyv14mjj";
-  "Agave" = "0ar50csbsx0rhm3zbi3jf2c9r7wpx20lpmij1i205p53qbiihpv1";
-  "AnonymousPro" = "1is1jgxslmjy4pag137yyh99cf6dvlbkwwnaf91i73ad2w2mm2hm";
-  "Arimo" = "0a5s4flni7wggw5cc9mcc0ipcbmm786fmh2b2y7kp2d3i92sq76x";
-  "AurulentSansMono" = "10agjvrr18ddh8gmdv3ih2lxvrklc65vwsrzzi89h0f8jcas50l5";
-  "BigBlueTerminal" = "130p26r3b2m66ycd549sirvysicr3ld3l8qmrdfw9fr4jva8767s";
-  "BitstreamVeraSansMono" = "02dwhxs7agr3nbwslimryd3wq41wxsw9as0dk3czyjwrgiiwqbzh";
-  "CascadiaCode" = "1y06c8sfwy3pbxda56z7b7awrhia30f7xylj4m1wsnqql5bkwz21";
-  "CodeNewRoman" = "07y2yv9yi35lksiinpm0pxl5jjlbhffnm3mqjqr9292k0d76wrr8";
-  "Cousine" = "1cr1l25ynis1wf9rh0hdyaj4v4cvpv8ci359qjlhhpai5vspr273";
-  "DaddyTimeMono" = "1qj1fqrass97hnn2vm9wdmhyn99w5xk1swm2b1kp70bjbp4jarvh";
-  "DejaVuSansMono" = "03z80lhg128r4ivpcixcxfradn2n9hnwdk2bnbk7z5brqskh0sfy";
-  "DroidSansMono" = "17kvbcsasvfz339ld390msw8715ydfd5vvfm8rm6lyb34rv1z53s";
-  "FantasqueSansMono" = "0whjkl0dk1w4f29vw4jnzx8zwll9fl1axxnmsch9pcm3q7rwzpb5";
-  "FiraCode" = "0wn127x4i4l64v8ql32fw64k82iv9z6q0gkf5p285dcrlbjih04x";
-  "FiraMono" = "0cl4ssdylydwm4zhms2400c7idg0mf7yzsqds2qm7im744m6gkr7";
-  "FontPatcher" = "0hidpffswnz4375s61wq76djn0wilcgcmwz4b0v5gs4hz0zj0yp2";
-  "Go-Mono" = "1w9a507lnxv50x0xlj28ypijvvgcmypk6i27i367gkwsnnn6sqpp";
-  "Gohu" = "11gd9mzj6jwkxq3mxa33i0gb3s5f3dn00lnw360pamc5dyakr6l0";
-  "Hack" = "05vp3315bigfnr6p2fb884jrw489lhhpfqp764h51rldhf6674pj";
-  "Hasklig" = "081z71gfk3i1dqmy6myjygrk65bd7ln6p761i8j6sw3jx0567ml6";
-  "HeavyData" = "1fawn2xfq5js661s5wqjpfbfksg6n38r6n4x6zcgmr47g5hpnpmn";
-  "Hermit" = "0gz6vhlgpaljg41w1fddrv58jxjrngyi101vzm2gc8gp7ym4m4ad";
-  "iA-Writer" = "09m4039hzjqinx3ilzddq2msb64iz1y0ba43k2jd33b66svpi37a";
-  "IBMPlexMono" = "0vwrqy0v2swfh63ikp1lbh6cl4f2qv2q28lk2f2dd6kzzg28p6qj";
-  "Inconsolata" = "0n4nqbry3i019b9zbcawjqn5i7kf04p542sbbmnpi6vpfiv7fi5c";
-  "InconsolataGo" = "1q2dq0jrcd1f611icj1zcwp3zbdrrfxq5882d7blkrbhnlj3jywy";
-  "InconsolataLGC" = "0y29y7vk3x2jvi0ca8lxb8z2w9ww00gpsvkh5qvwxxqxhp5qjafk";
-  "Iosevka" = "1j7bb0vf0hxvi55w4q3bnqhqwn9pp2i58mj79nz0qi59sals3qbm";
-  "JetBrainsMono" = "146w91f1x4709wf52c2rh315qcgpph61cgr07ysn154hnwg5miqj";
-  "Lekton" = "1s5dmk24n119hlsj2aw99d5g564adn40vmyrqgzi3kh72zpqlixy";
-  "LiberationMono" = "06miqkf15h8ficd44rh755lw56i2nqcyxaf0vwa2zvls0v5mk2ar";
-  "Lilex" = "0zbgkj20dqnb5hmh52cmcn175zhc55bz1h1gi3ngmfi6nwgn20vz";
-  "Meslo" = "1d94ligqlngj4lwclah1w3ksvb3wg1iqjpmgblnxl36cd965pjqm";
-  "Monofur" = "1x43siij45h7yz1cw8i32kvdqx1n6zgc9qrj179ms1jl180lj1pj";
-  "Monoid" = "183qd1gpf78j2bipr4xh43kwaidlw3sfl8czzngkfdbpymssqak4";
-  "Mononoki" = "1vpdcmwb406rxgvbarhmb3fpzaj53xgg05nagr33vhpzp7d999b1";
-  "MPlus" = "1a7pb4dvh38bsdsjpbnb01pyn07rx0pwwr287i4vy1p46i39qm9m";
-  "NerdFontsSymbolsOnly" = "0zgjvggb7ipssnjcqlw230pkb4vqpl6xzq42wqk9pcgsv7wg09nv";
-  "Noto" = "17p48ig61dgzgd7fyppw65vdj1isg85w4xcxqjkaqx1225w4k8f9";
-  "OpenDyslexic" = "0ypzyhh00vgd1ws6wh23sph9ycp193y5x9aimscxir8sdbnx3sxp";
-  "Overpass" = "19k8kj9gid1m52b55s5jn8m5kslsgm16jqdifj5as2pd2bgjpwbh";
-  "ProFont" = "1wrmh6jqkbygwba7nsfq5ycw84rqp4mpr10bd50cr7p9inkddq3n";
-  "ProggyClean" = "066k2zdihv1x6vbsdalw5cyygmw27b32jvnvq774ry9bbz8yv4l1";
-  "RobotoMono" = "1glqsz3h7rxs55jf8bycvzxd2snf7jd9qgd4ra0jn8h0qkgvsfgd";
-  "ShareTechMono" = "0j3ribfylx3hnqir7i82pgyb56qlvlzp1y1c6lwvw8k15d06y7fi";
-  "SourceCodePro" = "0zdy8xr2ka9m64d69380plz3xaq08rxwdv8idzxbkhfykrp1j3cz";
-  "SpaceMono" = "1nqkqj0jxfj54wlcs6d2618b89y2fs2pg77kvfr4bc45lrqlbxzk";
-  "Terminus" = "00qyvxjv7aa90xn4bmpygwm0llzd1rr7y0szdbv7h5n7i80yx29s";
-  "Tinos" = "11ii28g1wv6ajpkbvw51vg47s3ww4lss46mh4pd0pf0fzz54gfcc";
-  "Ubuntu" = "0vc8rfpqvajj4xd3anqrnx8g54mhnz9z2h4287g21qf2n1qqagn4";
-  "UbuntuMono" = "0rzd625krvvf1c04172ck2507szm9fq6isydgqyhhkr1kwzx5pzq";
-  "VictorMono" = "09nf02zig9kvgvqqwd6dynx3cidjnlq8sa3qxqw3b313pzia8k3i";
+  "3270" = "1q9pq4jksp26l9vcck99vw0wcqa6i2yzk7bryvk1vsyy0sad7xr4";
+  "Agave" = "1g2z4lzmixq34s0npyplbw7hwkcr5vl701ny34m6drw0ibqaa6aj";
+  "AnonymousPro" = "0whc204b62hfyl1l1m92vhxd5vcg78jl9qa2blvsz9h29i10hj89";
+  "Arimo" = "0sjlp9bj182vpfcs4vrkw9zcav3nr7lf7njlyzjkkqdgcj5pkvaw";
+  "AurulentSansMono" = "0yg4qf83j734g3mrxhd6m4m3phr0p7fssdq4b5xjjd0y5p9wkhp0";
+  "BigBlueTerminal" = "1vm0qzsm4plyzfb2hr13hyxmrxqv3sgr6jglwq5r5m7vdzbl1pjw";
+  "BitstreamVeraSansMono" = "18krmpaxsaqn770yy39h9rvp6nfi4ai32piq1kb11qp844vnrgmk";
+  "CascadiaCode" = "1h93zryxias6gw8ynxq05k1siwimpx8ymg1f863bv1fji3jj90bg";
+  "CodeNewRoman" = "1crwn4wgnbgxhrx8r483gl22nc7r45jfhzaw05fjmfz8nnqmf8gf";
+  "Cousine" = "1lsz88kl2s20v5ymz3c0qhciyqnz5favzx3sr22w8w251g9scn7g";
+  "DaddyTimeMono" = "1c4qpr7jf6z544sa4dlg3lpwr9jx4sdmc9xi54xsc1rscz9nbs0b";
+  "DejaVuSansMono" = "0mnswh7ggqsxbyvi2jl5xhjpjnbhldgl21v4hkaxdi8nsinjs7q9";
+  "DroidSansMono" = "0jp7hrhsss86jihvllhsbg60g0xr8cri9his1fid47ykjf0yw0fy";
+  "FantasqueSansMono" = "09advh1a9j7fm5wzah8i8ckx64riss5hcmy9fjsq73xmf9hk6vah";
+  "FiraCode" = "1kn678xpyh16xkzjz2376jnkm5lbw3vi0lahy9dhaa7dxbb06ib1";
+  "FiraMono" = "10qkx6p9c1gw109ibw4smz7p4xdfnk6vqbyg0ga4q4kzc02wab12";
+  "FontPatcher" = "0swrwlqa4mqp5j8ib9hp3bgnibnfa9x7fzlficw2k5jw70aixxjd";
+  "Go-Mono" = "16443kcg5rd5f8zzdn21k7sj0jby1bbvn7rdz5y0bvbk509yh1sa";
+  "Gohu" = "12qbad9zgfvvs8nrd14rh6ms0mx3zm9i7rcbhsk1cp2zvp054qb7";
+  "Hack" = "1f50xfdfzna3387f1kznp2qnnssz1gjhls8ra8l57y7ay4403ghq";
+  "Hasklig" = "07aa8jlbc449kzf83486p2bqni7hxhrxlnd761qd8g1l5g7d7rkr";
+  "HeavyData" = "0fdcswjbx5nybdf2kj603jngkqn4q3mgi90ywi7g1bml0dh0m1p4";
+  "Hermit" = "14c16ydxn6qzh9yy12c1lkq5l5symarzh3sljl1zddxwkkpymxdr";
+  "iA-Writer" = "0v704mfh2jj99rcyxdhmd5ck4bq3jyjqvdk78shqcyy62063hj2z";
+  "IBMPlexMono" = "1ahycl04fa9121rykwcv89c22rr5z3h7ps6qvh2jnhx7j6nnvvsh";
+  "Inconsolata" = "0vf50nzykk0b2pmxg75jbmcx2g6b0kwpf0riblwc5qx9zpazki95";
+  "InconsolataGo" = "0axxpjn30g36x8j45r9yjnvqssq5963519k1mmns4dfxjr9nrf3k";
+  "InconsolataLGC" = "1s7bvkasjdq5kk2nyg4hy2x245sgsghv5rg2yrcsqyv7bg2hhyid";
+  "Iosevka" = "00kkpn0zqaw35kqvd2dvnwkvxiwzj972jxsk6sfc81jsvi329k1i";
+  "JetBrainsMono" = "02cgkc0128cgip2m6c5kawa64kxc6b8j41l8lr9176dapprng1r9";
+  "Lekton" = "0l862hzv1kf6zgwzwcczbgbfhd8vbw25almby1ari5r6i385lc1p";
+  "LiberationMono" = "0i7yd9alvgz5xwby6krb1fyi6a9gkm2lcd8x015w3nhhr2agaq8y";
+  "Lilex" = "1bpsvafzkd3pk55k8802mnj1jhy582c1c6wkpgyp2l83c0n4gk6h";
+  "Meslo" = "0qll5p9hfjxgqiixbgxl5y7ai060i2xjyakf34gdcpfvah3z3sd9";
+  "Monofur" = "12nd688snwdxqbyfsqrb1akz29gi5857q22c8zy56c6lhhv6vcx5";
+  "Monoid" = "05yyy906cabw8mm0j2ysihqi6m4s31v6n65g6m01rs33xxgibgqk";
+  "Mononoki" = "19b7gjqcwx4717j4rn77synka6xylrn5s1ix7h5p89gk4v0jf00g";
+  "MPlus" = "1fchccv20iaa8cdbycrcl0vqi16bwbfr6frqpi34maigvq5l8am1";
+  "NerdFontsSymbolsOnly" = "0c02fi5riwva2mg3apgxq6hi9q2qgxvxrz5y5wzx4cssnz89jzqk";
+  "Noto" = "156gbd708kxf507d18yxcsmhnakwz7ifw2g0hv1ffp3bgjv70y9q";
+  "OpenDyslexic" = "1pgm4nqqlka29d91rz7j0sjc8a2mr6miy66nr8ij9var0m2xcybl";
+  "Overpass" = "1cmiq6j7rckzrrl87bi3qpywhlyfjs8gl73gyq5a07axcfa2qqlj";
+  "ProFont" = "1fmsckcpa80i8h5jhp9fjcprlpjs0hdar5hz0slr9zj0v6n9yw25";
+  "ProggyClean" = "1035i6m1wmlgkblg71p8wfzdas5a6sakrsynal3nks0k4ymhc8ih";
+  "RobotoMono" = "0prqr3zkxq2bbbvw8k1zjz56y859v9b8xfvyjqqdgyrfy5kg09im";
+  "ShareTechMono" = "14a0iyrb398i7ghfz71lcd6gai21mnfb6yd4qf1kd1w4fjiabxhc";
+  "SourceCodePro" = "1vsianbmzciq207j77z5j9a77kdy2y4zhlwryicqnvkyscpsz1b5";
+  "SpaceMono" = "0jacspz17zjpnhzlsvvzqr38vhv9d8d7b7hndd2132w2a5y4js8i";
+  "Terminus" = "1yjpw7h2d3sbrcsfmjcll3prmi6siw6y1f6r6ba6d5207dhmzksy";
+  "Tinos" = "0485cfxy395sy97wihc23zfhmjv3mshlswpb1nr6vxj5kh2kq4dz";
+  "Ubuntu" = "16k6pzgll3bhnj5adih8b2dvmc3jwq9k1h2cr3cp17gp1sn6f5hr";
+  "UbuntuMono" = "08yp2sknwv2xyslj7rlnk9l7sw46jlvx4f67ghbcc7qx9a86rbdw";
+  "VictorMono" = "0sh616pwhrjd88dygi09fl8f7yi85f0rvihvxwyryibwjn62ba68";
 }
diff --git a/pkgs/data/fonts/nerdfonts/version.nix b/pkgs/data/fonts/nerdfonts/version.nix
index 78c409bb9d7d..d1d6bada28fc 100644
--- a/pkgs/data/fonts/nerdfonts/version.nix
+++ b/pkgs/data/fonts/nerdfonts/version.nix
@@ -1 +1 @@
-"2.3.0"
+"2.3.2"

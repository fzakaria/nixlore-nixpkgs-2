From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nerdfonts: 2.3.2 -> 2.3.3
Date: Mon, 23 Jan 2023 18:39:39 +0000
Message-ID: <212292.patch.2aeaf13ae656@nixpkgs.nixlore.dev>
In-Reply-To: <212292@nixpkgs.nixlore.dev>
References: <212292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212292/commits/2aeaf13ae6564cbd0b515207c5522951b424c0af
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerdfonts/shas.nix    | 106 +++++++++++++-------------
 pkgs/data/fonts/nerdfonts/version.nix |   2 +-
 2 files changed, 54 insertions(+), 54 deletions(-)

diff --git a/pkgs/data/fonts/nerdfonts/shas.nix b/pkgs/data/fonts/nerdfonts/shas.nix
index c677803515bc..b8b5f490e3d6 100644
--- a/pkgs/data/fonts/nerdfonts/shas.nix
+++ b/pkgs/data/fonts/nerdfonts/shas.nix
@@ -1,55 +1,55 @@
 {
-  "3270" = "1q9pq4jksp26l9vcck99vw0wcqa6i2yzk7bryvk1vsyy0sad7xr4";
-  "Agave" = "1g2z4lzmixq34s0npyplbw7hwkcr5vl701ny34m6drw0ibqaa6aj";
-  "AnonymousPro" = "0whc204b62hfyl1l1m92vhxd5vcg78jl9qa2blvsz9h29i10hj89";
-  "Arimo" = "0sjlp9bj182vpfcs4vrkw9zcav3nr7lf7njlyzjkkqdgcj5pkvaw";
-  "AurulentSansMono" = "0yg4qf83j734g3mrxhd6m4m3phr0p7fssdq4b5xjjd0y5p9wkhp0";
-  "BigBlueTerminal" = "1vm0qzsm4plyzfb2hr13hyxmrxqv3sgr6jglwq5r5m7vdzbl1pjw";
-  "BitstreamVeraSansMono" = "18krmpaxsaqn770yy39h9rvp6nfi4ai32piq1kb11qp844vnrgmk";
-  "CascadiaCode" = "1h93zryxias6gw8ynxq05k1siwimpx8ymg1f863bv1fji3jj90bg";
-  "CodeNewRoman" = "1crwn4wgnbgxhrx8r483gl22nc7r45jfhzaw05fjmfz8nnqmf8gf";
-  "Cousine" = "1lsz88kl2s20v5ymz3c0qhciyqnz5favzx3sr22w8w251g9scn7g";
-  "DaddyTimeMono" = "1c4qpr7jf6z544sa4dlg3lpwr9jx4sdmc9xi54xsc1rscz9nbs0b";
-  "DejaVuSansMono" = "0mnswh7ggqsxbyvi2jl5xhjpjnbhldgl21v4hkaxdi8nsinjs7q9";
-  "DroidSansMono" = "0jp7hrhsss86jihvllhsbg60g0xr8cri9his1fid47ykjf0yw0fy";
-  "FantasqueSansMono" = "09advh1a9j7fm5wzah8i8ckx64riss5hcmy9fjsq73xmf9hk6vah";
-  "FiraCode" = "1kn678xpyh16xkzjz2376jnkm5lbw3vi0lahy9dhaa7dxbb06ib1";
-  "FiraMono" = "10qkx6p9c1gw109ibw4smz7p4xdfnk6vqbyg0ga4q4kzc02wab12";
-  "FontPatcher" = "0swrwlqa4mqp5j8ib9hp3bgnibnfa9x7fzlficw2k5jw70aixxjd";
-  "Go-Mono" = "16443kcg5rd5f8zzdn21k7sj0jby1bbvn7rdz5y0bvbk509yh1sa";
-  "Gohu" = "12qbad9zgfvvs8nrd14rh6ms0mx3zm9i7rcbhsk1cp2zvp054qb7";
-  "Hack" = "1f50xfdfzna3387f1kznp2qnnssz1gjhls8ra8l57y7ay4403ghq";
-  "Hasklig" = "07aa8jlbc449kzf83486p2bqni7hxhrxlnd761qd8g1l5g7d7rkr";
-  "HeavyData" = "0fdcswjbx5nybdf2kj603jngkqn4q3mgi90ywi7g1bml0dh0m1p4";
-  "Hermit" = "14c16ydxn6qzh9yy12c1lkq5l5symarzh3sljl1zddxwkkpymxdr";
-  "iA-Writer" = "0v704mfh2jj99rcyxdhmd5ck4bq3jyjqvdk78shqcyy62063hj2z";
-  "IBMPlexMono" = "1ahycl04fa9121rykwcv89c22rr5z3h7ps6qvh2jnhx7j6nnvvsh";
-  "Inconsolata" = "0vf50nzykk0b2pmxg75jbmcx2g6b0kwpf0riblwc5qx9zpazki95";
-  "InconsolataGo" = "0axxpjn30g36x8j45r9yjnvqssq5963519k1mmns4dfxjr9nrf3k";
-  "InconsolataLGC" = "1s7bvkasjdq5kk2nyg4hy2x245sgsghv5rg2yrcsqyv7bg2hhyid";
-  "Iosevka" = "00kkpn0zqaw35kqvd2dvnwkvxiwzj972jxsk6sfc81jsvi329k1i";
-  "JetBrainsMono" = "02cgkc0128cgip2m6c5kawa64kxc6b8j41l8lr9176dapprng1r9";
-  "Lekton" = "0l862hzv1kf6zgwzwcczbgbfhd8vbw25almby1ari5r6i385lc1p";
-  "LiberationMono" = "0i7yd9alvgz5xwby6krb1fyi6a9gkm2lcd8x015w3nhhr2agaq8y";
-  "Lilex" = "1bpsvafzkd3pk55k8802mnj1jhy582c1c6wkpgyp2l83c0n4gk6h";
-  "Meslo" = "0qll5p9hfjxgqiixbgxl5y7ai060i2xjyakf34gdcpfvah3z3sd9";
-  "Monofur" = "12nd688snwdxqbyfsqrb1akz29gi5857q22c8zy56c6lhhv6vcx5";
-  "Monoid" = "05yyy906cabw8mm0j2ysihqi6m4s31v6n65g6m01rs33xxgibgqk";
-  "Mononoki" = "19b7gjqcwx4717j4rn77synka6xylrn5s1ix7h5p89gk4v0jf00g";
-  "MPlus" = "1fchccv20iaa8cdbycrcl0vqi16bwbfr6frqpi34maigvq5l8am1";
-  "NerdFontsSymbolsOnly" = "0c02fi5riwva2mg3apgxq6hi9q2qgxvxrz5y5wzx4cssnz89jzqk";
-  "Noto" = "156gbd708kxf507d18yxcsmhnakwz7ifw2g0hv1ffp3bgjv70y9q";
-  "OpenDyslexic" = "1pgm4nqqlka29d91rz7j0sjc8a2mr6miy66nr8ij9var0m2xcybl";
-  "Overpass" = "1cmiq6j7rckzrrl87bi3qpywhlyfjs8gl73gyq5a07axcfa2qqlj";
-  "ProFont" = "1fmsckcpa80i8h5jhp9fjcprlpjs0hdar5hz0slr9zj0v6n9yw25";
-  "ProggyClean" = "1035i6m1wmlgkblg71p8wfzdas5a6sakrsynal3nks0k4ymhc8ih";
-  "RobotoMono" = "0prqr3zkxq2bbbvw8k1zjz56y859v9b8xfvyjqqdgyrfy5kg09im";
-  "ShareTechMono" = "14a0iyrb398i7ghfz71lcd6gai21mnfb6yd4qf1kd1w4fjiabxhc";
-  "SourceCodePro" = "1vsianbmzciq207j77z5j9a77kdy2y4zhlwryicqnvkyscpsz1b5";
-  "SpaceMono" = "0jacspz17zjpnhzlsvvzqr38vhv9d8d7b7hndd2132w2a5y4js8i";
-  "Terminus" = "1yjpw7h2d3sbrcsfmjcll3prmi6siw6y1f6r6ba6d5207dhmzksy";
-  "Tinos" = "0485cfxy395sy97wihc23zfhmjv3mshlswpb1nr6vxj5kh2kq4dz";
-  "Ubuntu" = "16k6pzgll3bhnj5adih8b2dvmc3jwq9k1h2cr3cp17gp1sn6f5hr";
-  "UbuntuMono" = "08yp2sknwv2xyslj7rlnk9l7sw46jlvx4f67ghbcc7qx9a86rbdw";
-  "VictorMono" = "0sh616pwhrjd88dygi09fl8f7yi85f0rvihvxwyryibwjn62ba68";
+  "3270" = "03rf3prn4c9q5mggbdzpp3la7in1dq12anqxjpinxwla7ngdh4rv";
+  "Agave" = "177b2yljw4fxbsmjp8yrwvjzj9186f8g0s59xnz56nrl9ndx84qm";
+  "AnonymousPro" = "0qn5xa37g9y47ski5hc2vxhvfbfpl58ranpziiw733kv83pkbkq6";
+  "Arimo" = "0b69gh5qgl0v6b1cirma7l32yxj2d53w305gpfr6flral3ljq6if";
+  "AurulentSansMono" = "165hfg67061zqbs28fl66ldi910n5pnzb6n6d39wh70pclgy2g4n";
+  "BigBlueTerminal" = "1adindb4lvihya3mphmshk4vigragskyrx6ixydrp8i1f7s9sp20";
+  "BitstreamVeraSansMono" = "0mi9j69f8s48fygwb7fz9m81871nvajh895mpch7qj69xmpp9acs";
+  "CascadiaCode" = "13vlfbagjx033j97li6ypvr0zhxbm96lcz8xcn715225mslr2ib4";
+  "CodeNewRoman" = "1r4q48p315x021m0qrd1xmfgqw4xif3snlc764hq5iy10vxdv9ni";
+  "Cousine" = "18m2dlcg6dymi0xwrky4q7ynjx4bqnr5lnvbgr9cdnyf3zz9b6rj";
+  "DaddyTimeMono" = "0qq5lb4xpqggaz0bml8c2awlgwal6xvyx9nydxqgs672jq7hn1cd";
+  "DejaVuSansMono" = "1qnl6gyfyq4cyx0nyl7f39cm3mz33rfngv9kq2g7b187n4dmawaa";
+  "DroidSansMono" = "1l2cl2ryv9p7wlg6q5zsmg5wmfp27s3h47lq75d07chydyr08vii";
+  "FantasqueSansMono" = "1m2xkr7dhfa9bn9vha0s1x7sl1n8l1kdl8f4c876cwjh1mvrwkar";
+  "FiraCode" = "02gnxi9rs25i7mpzkir62w6khvijpma0j0sm3a7gfm0kfdkqzi8j";
+  "FiraMono" = "1kn5vl90xi6ba7msfgwvv9frpfr33xv8q93r62lnqs3avfk743j9";
+  "FontPatcher" = "039yiz7clkghyc6djf4zcaq6k83w2jhxcy66z4i9zmqh3km81wlr";
+  "Go-Mono" = "0bmd7r38ss754gpkndlag0gxap5ga473y778fyrrr3ccccg6d8iv";
+  "Gohu" = "0cvfdli8kzrd9n2h152432f8zr9ffvp29vsfcf98nla3ax2p0v05";
+  "Hack" = "1q3xdlpxps41pi724697mb5bc98mmql8s2lc4xh9zwddjvchd3zl";
+  "Hasklig" = "0xmg0h5bjjiqj00pv51q2babfm7j6bl1b8r1w26z95jvrpnifi1z";
+  "HeavyData" = "1rppgk2lj95kv67c9s97wkqkbrmyp5y7qm1b0a1sk49sg7l4mljp";
+  "Hermit" = "1cw8ia9b5adb7z63cag6l25sahp82gr6bsz9qqc3p12nzi5lxsk8";
+  "iA-Writer" = "01bx8j6hqpl5zmx96d6zrwn3n6ckic5zxr53wls6zdmp01wnkg72";
+  "IBMPlexMono" = "1m1qzxls16cfsxwly5r4vlwpfv477sf3gi6yj9krvkxp0d5ymz74";
+  "Inconsolata" = "1vavavjdiwrlxy9klp0cm6pvmr0nkl7dpls7ja79zgkw7yjhsifq";
+  "InconsolataGo" = "0cp76c6s2r3q8vgild0jpc94b13ypzbyvmas9gwhq1mvf24k4jp5";
+  "InconsolataLGC" = "16a59y1idqp1zgkw9wxcdgcjg6bjlxwbj3a3a00h4gwkczlp2r42";
+  "Iosevka" = "0qg88d2rqbm1x0vfyyr495dznnviga8979dg0ik5yw27fc43hrjj";
+  "JetBrainsMono" = "19ja9dksxq2dl2hi8nyflvl7skyi2wd65s4z14jcilbynxmk2z0q";
+  "Lekton" = "03378znmbss5qq75jmc0r51qwpxsiy2ng8gi164s2mjykr83gr2n";
+  "LiberationMono" = "13r13drx8r1mkbndfw6ip48sjyhf6qw0wgrwyqlgz5dcm3z9c3gx";
+  "Lilex" = "1w2iw9ksnkmwa37a30vrlwg6sxh6l19wc95f8s5mx06sa3ywfs11";
+  "Meslo" = "0fli7njkhq89ykdmdch313mzswlb23b716d0656qw8q3fbyh9dzh";
+  "Monofur" = "0lhfm5dxh4nsq0whwvpqbr2grb27pl03wi7l7vdjbf5x1iacrpfp";
+  "Monoid" = "1jrknl6yz6k6a8l9iiw2s74xkfqckn9y9vjdk49cyf2iy3fzbi30";
+  "Mononoki" = "0jw1kx7ryakx1wdgk9jf2ygrcq65wjaar5w1bggv5zlsxpxdllis";
+  "MPlus" = "1lvmv4vcs36137fv1vbw3vnyxxar8klgngn77202lhgvgi44x60a";
+  "NerdFontsSymbolsOnly" = "0sizriiwa7xh2dscz96gyr4sg04dxxi4f3sv27qk3g46vq0ciw4w";
+  "Noto" = "0dwjj3l7ryx7ysbnp5hh81n3qqqn3yf4h8jypm4ri96vf360myad";
+  "OpenDyslexic" = "1gpmzcgp6bpidi8h1l5a0n3q912swqk04mdhqwpqskj1jn77d2hb";
+  "Overpass" = "1ywp6fphy6akdfd96a37jqcjqry9w15zr0r609vf5a11n1aq3s0w";
+  "ProFont" = "0g3qa8lcp199mln5myn3yn4hdgyx3n16ajdm8a7anjfi9im2i6ns";
+  "ProggyClean" = "0q4m7kq3k0ga6i2kr6a4k59na8b7m6zvvj9zyp61375lm6wb3bv2";
+  "RobotoMono" = "0j055qjm0x4ksy19snplykm9dm9jkmn9swsis49k96mfw7wx9mfq";
+  "ShareTechMono" = "055hg15ghd1ca8wxq3sfjpck8w4x6qnzjyn3r8rslyrbhl51v9aj";
+  "SourceCodePro" = "05fs5ralnz9m6zdck9bvzf1rjgr4f5m1fr9m51cmr60wzhag9qsz";
+  "SpaceMono" = "1m3x85qzykxg5mb56d1zgl367q55ndndxzzmsrlibmybqvc1ffq9";
+  "Terminus" = "0fkqd85qfp8dk8sbyjfxirfiwlfl9a40z8jhybzzd7ys4yrzlq1c";
+  "Tinos" = "11bbg7ssf7wndxrm6kklggsfhmyaijfg4xi6cw743kcwzfvi8kd1";
+  "Ubuntu" = "14w55vh42mz5lvbpl4p1vx31hba957c5345qfpmym5majz83hx3q";
+  "UbuntuMono" = "1xybn0q1xx5sidhllna5y7584fl75qw6v5alb2p1b6933a5czg0m";
+  "VictorMono" = "02c5c9ljnmkf4awfhbjna6g86220ckv977rrc1sh6qr7q8zci6vr";
 }
diff --git a/pkgs/data/fonts/nerdfonts/version.nix b/pkgs/data/fonts/nerdfonts/version.nix
index d1d6bada28fc..1719346d0931 100644
--- a/pkgs/data/fonts/nerdfonts/version.nix
+++ b/pkgs/data/fonts/nerdfonts/version.nix
@@ -1 +1 @@
-"2.3.2"
+"2.3.3"

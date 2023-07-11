From: "John D. Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy_models.*: 3.5.0 -> 3.6.{0,1}; add Slovenian
Date: Tue, 11 Jul 2023 15:02:37 +0000
Message-ID: <242860.patch.e2b5ee3a9ee5@nixpkgs.nixlore.dev>
In-Reply-To: <242860@nixpkgs.nixlore.dev>
References: <242860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242860/commits/e2b5ee3a9ee5d9fb32cea895c0d8e4b7d4330b85
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spacy/models.json          | 328 ++++++++++--------
 1 file changed, 176 insertions(+), 152 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/models.json b/pkgs/development/python-modules/spacy/models.json
index 8c6987d95d91..40ef8a8c7aff 100644
--- a/pkgs/development/python-modules/spacy/models.json
+++ b/pkgs/development/python-modules/spacy/models.json
@@ -1,458 +1,482 @@
 [
   {
     "pname": "ca_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "01wssrmfjnx2lycqbpjpvzpfymwhiy1336s1123y747q7klzic08",
+    "version": "3.6.0",
+    "sha256": "09pfwssylma7m7wjh1yq55j5y60c8by1h59gpkwkiiwkjgvrdfrq",
     "license": "gpl3"
   },
   {
     "pname": "ca_core_news_md",
-    "version": "3.5.0",
-    "sha256": "0z8p2wqp1jsv9ipiqkw7c144nla2xgfwzijkwbb6qf4k2gdizzmq",
+    "version": "3.6.0",
+    "sha256": "00ji1jk4r3a2qf3sxyykvd9jhzk910s5pwfyrpd2d55baw7s2i9w",
     "license": "gpl3"
   },
   {
     "pname": "ca_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "0kwifrwf8iaxpry7v453hf8vawlwqpqm9df364k4ai6bhcpqad3k",
+    "version": "3.6.0",
+    "sha256": "15jxisdzfg3ipmzf5x61csqsn6z5k0xh5bv50x9s8i7sn3p766mj",
     "license": "gpl3"
   },
   {
     "pname": "ca_core_news_trf",
-    "version": "3.5.0",
-    "sha256": "12vlgy6n2xmap1z8fsf44dbnrw69fbdipss88v9ivwffn6yy3mj8",
+    "version": "3.6.1",
+    "sha256": "1ka50gn0pvaq0ixl2f6fbr3zkcbg2hc8rqsh48nkx42h1h31qsks",
     "license": "gpl3"
   },
   {
     "pname": "da_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "1289r8qmzfzwyvsz3dvl6r6wrbr6s1jfw1nmb0bpybjzcp48nfnh",
+    "version": "3.6.0",
+    "sha256": "1gamm2dk8x1kwyk634bixi9b11x5mzj4c4qd7r7ipr23qgl7lm2g",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "da_core_news_md",
-    "version": "3.5.0",
-    "sha256": "1i3vamzxnv6xfa1ky2zf6cb9c0blvm5rkfmif15kvgfkjbmhi7id",
+    "version": "3.6.0",
+    "sha256": "177g30vj4vn863pb1h5w8ka8dl51q5jc1gzbp34z1jhqvjm4dd69",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "da_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "0bmbk6vnad3xqhg0jg8dhfhh75vyahsm16mn8ddzchhl7wm8axcc",
+    "version": "3.6.0",
+    "sha256": "0r7sdgffis288p9d7x8m7jrlgxb74ypaam4yrprm48fr8h9yrvlf",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "da_core_news_trf",
-    "version": "3.5.0",
-    "sha256": "0b8mxr1ajyw8ccm0khmcp4n3jcxl4syfrmiy9kzf3cp4hcrnqnxy",
+    "version": "3.6.1",
+    "sha256": "07scglszz5zv953d40m4vhnwr96p9gkwm0mr6flkpg5gkzqlkrbp",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "de_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "0l3sg853xfkab7mj41n370x37iksp79nrjp7s60hhajpfbl546a0",
+    "version": "3.6.0",
+    "sha256": "0nxk3nclaxcyy3z82q036npwz5j95gbpfnj5wgc9da55arnjp4pk",
     "license": "mit"
   },
   {
     "pname": "de_core_news_md",
-    "version": "3.5.0",
-    "sha256": "01z9bg59k4aw324dzwa3hlf8fg8yys70k6c3ih93if55svfc5xym",
+    "version": "3.6.0",
+    "sha256": "1f1mmmrc400xdc95g97sih1z71hzw4zvw0gw1fz7df8533a94s74",
     "license": "mit"
   },
   {
     "pname": "de_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1qlqiqadv8r44a2y6iwpf28khmixsnwm8pss6miwdn0k5xh4kqbp",
+    "version": "3.6.0",
+    "sha256": "10cm6sll83x9pb8v8fhqlvl8xpdwh0002vly5bmi55yh1hcj1zpm",
     "license": "mit"
   },
   {
     "pname": "de_dep_news_trf",
-    "version": "3.5.0",
-    "sha256": "0d5vkdz653yhqwykn39xm78vmxn9bcl5a9wh6hsvzhg9brffh2cn",
+    "version": "3.6.1",
+    "sha256": "02yap7q1my4x4mwsfw5hh6fhryicrxcp7dfvqv9i51rmy07c6cck",
     "license": "mit"
   },
   {
     "pname": "el_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "1y0na4fz3jfsjh43prc76rmkc508vk42mi9mgahz7n7nwfgyxspj",
+    "version": "3.6.0",
+    "sha256": "17ww5azd812i6x1f6497b02yk46dcf28330ydld7fql8iar7v3v8",
     "license": "cc-by-nc-sa-30"
   },
   {
     "pname": "el_core_news_md",
-    "version": "3.5.0",
-    "sha256": "10li1rklw2yjs5rhzm2cr2pa0x9wx504hamkyb2d9fkcq1vnj3ds",
+    "version": "3.6.0",
+    "sha256": "14j768i5f5f4iv57ay8l91x83y3fy1plvw5d3mlqc70yghx6wbkr",
     "license": "cc-by-nc-sa-30"
   },
   {
     "pname": "el_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1j728bmmavhhn22k6ppz29ck8ag5y4299jir4y0bjjhn1ghmxq4d",
+    "version": "3.6.0",
+    "sha256": "1kd0ivsvra0nk6pshwfwql52yj7qwv1dsg2a88s2z0xbmh4cn4ci",
     "license": "cc-by-nc-sa-30"
   },
   {
     "pname": "en_core_web_lg",
-    "version": "3.5.0",
-    "sha256": "0ib93cn1nv5wv39dpxxs68nzmwr3j6qdc5l71mp6hi74cy0jqwr9",
+    "version": "3.6.0",
+    "sha256": "0fgww7aa5flb2ly4c8kdfsw5q9d13xqx7gx1gxqisa2fdh2ypnr1",
     "license": "mit"
   },
   {
     "pname": "en_core_web_md",
-    "version": "3.5.0",
-    "sha256": "02w0kjsbzmnp17p7b7cs4lqzg37mbk0ygva7c4qfb312x4wyr9vg",
+    "version": "3.6.0",
+    "sha256": "19n865lml2smi6kng5mbj81rald8kdv58wjp6z6zpidkmn4f775p",
     "license": "mit"
   },
   {
     "pname": "en_core_web_sm",
-    "version": "3.5.0",
-    "sha256": "09j61i5nrdy2amml3kij2xndqawha3dgdm7lg9f67422vpn8zlv3",
+    "version": "3.6.0",
+    "sha256": "1q3l6hmzwfnsw425akrk529zjkrxdqc4g8zbsq1apaj91c4s1wky",
     "license": "mit"
   },
   {
     "pname": "en_core_web_trf",
-    "version": "3.5.0",
-    "sha256": "1rqb9p8khy1zy041gsc04b5v9l4v0pc6nqzn5lm5p85161k55c7c",
+    "version": "3.6.1",
+    "sha256": "0h4y8l8fvivv3h9qkif647mpgdyzb0ihcf2fhxnn1x9x1lpn4y8y",
     "license": "mit"
   },
   {
     "pname": "es_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "0zw6z8aygh9pzdws88iclgnp277v0nlklykmdkkhqs75acpckzkx",
+    "version": "3.6.0",
+    "sha256": "1m1da5bdc177087v73yvr3cvjvpgmn5dmpkd7np0cdna28g6cpy6",
     "license": "gpl3"
   },
   {
     "pname": "es_core_news_md",
-    "version": "3.5.0",
-    "sha256": "1b5xsidys6jhq9rnv0q38q3hck11jx4z3yvmka83cbdwvzkncaq3",
+    "version": "3.6.0",
+    "sha256": "02ckcygw77z59ar2nxm9767a8iw022fhrn43l7zw6qhxckva0yc0",
     "license": "gpl3"
   },
   {
     "pname": "es_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "169xg2xwn3rkhal9ygwrnkb9xzdgz4rz3419xr252zji34cr8d6a",
+    "version": "3.6.0",
+    "sha256": "0fsa5g8nhdy38q9f9wnq99mxswsk9278xm63lg0292nsmvhwh12n",
     "license": "gpl3"
   },
   {
     "pname": "es_dep_news_trf",
-    "version": "3.5.0",
-    "sha256": "1py98kc6dxx5a6v6pc7hpldd6jm5s2a8vwp7l7d2jxadh947ma12",
+    "version": "3.6.1",
+    "sha256": "1yrpfqazjswimrg5vj7mlmz77cxx6dqaghwdq1pf39rknn5shc86",
     "license": "gpl3"
   },
   {
     "pname": "fi_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "0j3r01a0yqgj8apfjv1wkblhqg86yp2nzxv51nf99pi2nmh81jzx",
+    "version": "3.6.0",
+    "sha256": "1g60av3zijjkzjs23wlc9c6kr39qf0h3x0cc4wy7k2ijk2xkd7gp",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "fi_core_news_md",
-    "version": "3.5.0",
-    "sha256": "09qfzwyw6wfdmw1bgd1kfg1gdbmzal5z1r240djivxygzn6f1ixs",
+    "version": "3.6.0",
+    "sha256": "06jrfyr3rhqyhkxph1alil43j1wych4y4dd1ml8wcv9k6q4dyyyq",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "fi_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1ly71cacy0gr62acvc3vl8dxh2czd6zkm7ijprisdblw17ik9yln",
+    "version": "3.6.0",
+    "sha256": "11ahm7g9qy63v151dkfyrgvvmbhrzb3vk9b09xymzjgm0dskzxss",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "fr_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "1zjf348c60xf35zaldgykrlskvrryxv9vdaz49xlwq9caw0yzyh4",
+    "version": "3.6.0",
+    "sha256": "08fakwycnh0i311pmb03cvf7bflji6ig3bq4sifkxw1h92s5pbxy",
     "license": "lgpllr"
   },
   {
     "pname": "fr_core_news_md",
-    "version": "3.5.0",
-    "sha256": "1ph768pv2brv94fzydw8d2daxypvy61zwbmi4hbalgaar62lglhl",
+    "version": "3.6.0",
+    "sha256": "1y48r3mln8mhhcjj5a6kxkxw427z6hxadddavf3pp3ddjsibzz3a",
     "license": "lgpllr"
   },
   {
     "pname": "fr_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1vhamgrv7adk85i9b3s5bh6j0aw21rma5xcb3ggy9ay51jfmkzzm",
+    "version": "3.6.0",
+    "sha256": "13asb4hsw40w555hr0s5whrhb4wpa7c9pgsy3jbdyxphzrl38h9i",
     "license": "lgpllr"
   },
   {
     "pname": "fr_dep_news_trf",
-    "version": "3.5.0",
-    "sha256": "0ciyilnc5gx0f1qakim57pizj1dknm8l8gd72avmrmzg3z52mgl2",
+    "version": "3.6.1",
+    "sha256": "1ydhrk8sip7bsyzqgkzwbkqq1x6q4kxrrljly98x24dbxqzlnrln",
     "license": "lgpllr"
   },
   {
     "pname": "hr_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "1fvkzfi539fmp6jy3hjcrwvdxw5k6zc3h351s887xidlw3gs1kr3",
+    "version": "3.6.0",
+    "sha256": "1f4h7sl4514m95nzzw8rd5f7sijq1fdpbyy47zd4dfgmi32s3fgq",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "hr_core_news_md",
-    "version": "3.5.0",
-    "sha256": "1mi6k9qjxbigrl2fa60blyyz8b54jda5hc1s96vn9rykg4rni8cr",
+    "version": "3.6.0",
+    "sha256": "070391vs786sc7mq68ykbadxr2kj1r6bmmjmc3k964c3n9vdwwak",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "hr_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1s22mx7y5h135ry5l49az30l7mw7fdrz53s4a9gaxfsp9rzs474g",
+    "version": "3.6.0",
+    "sha256": "1fagyvllcpk6ljfjqw1p35z2gpymajpab5nlzqg1a6whr3yrlpq5",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "it_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "1z64s632wbjlqmnmppcnpf2pfrjbml30gbil7mk0qln2i2hrh0qq",
+    "version": "3.6.0",
+    "sha256": "005fl0g73v50vs0f449slvmhgb41jdm0g6pscq2rqskpj7wa0ac0",
     "license": "cc-by-nc-sa-30"
   },
   {
     "pname": "it_core_news_md",
-    "version": "3.5.0",
-    "sha256": "055gj5ai4rda5yc8lkhmfcwpfm7yfzyl6v05xhziz8sh1x4z58kz",
+    "version": "3.6.0",
+    "sha256": "01y673lf3nywwb9vgnvjgrq5k0ryqrd4fhhfcngzyxdq3y6sn2hp",
     "license": "cc-by-nc-sa-30"
   },
   {
     "pname": "it_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1fw262m7bl3g31gz0jb6fxrd385p67q82wfrsff6z9daxi3pi6ip",
+    "version": "3.6.0",
+    "sha256": "042b14mn843aymaprm72gllkg1dwyqi94xabnj4981dfaqgd8pay",
     "license": "cc-by-nc-sa-30"
   },
   {
     "pname": "ko_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "1q314wb114ynkf455cm8jd9jsx3yb6y0rrgf820ww31jlk5jzaa9",
+    "version": "3.6.0",
+    "sha256": "0ws26bhd77bys8s0yz4jp7cw53g9jxn5pm9lnyj31kw9n64dwffh",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "ko_core_news_md",
-    "version": "3.5.0",
-    "sha256": "0dy7kk4bvjl944vv2m4hcvppar7clwq28y2rk40i3022jbqh2nxq",
+    "version": "3.6.0",
+    "sha256": "0gk9qq634a0l787nclcn6450qcr2k439swdym1m3wl03bqffnf58",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "ko_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1i5q8dpyfa2sy80hr81r6s9dqpawp36ni8slz035b0wd9sq3i73v",
+    "version": "3.6.0",
+    "sha256": "0ywg39xjkaj8xbb3fdpp87cim2h42k7cmz4d5rnvfbgbcf8nsgsy",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "lt_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "002xalsrf85vg4c3gmj1zaka1zfy7smxv2xpqkl00idiixc5822y",
+    "version": "3.6.0",
+    "sha256": "0i23appicz0wmbjs6l5fq9r6i42836gd373r4j1ns9c89il95gvv",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "lt_core_news_md",
-    "version": "3.5.0",
-    "sha256": "0rd3jmy7d42q5vwgx5kdf24kzd333i5l6v7pjmc5qnq4vwhqr96j",
+    "version": "3.6.0",
+    "sha256": "161ng9m5zz3r3l84bfa3zm0w86lxkbf3ih9gxhpn0j9pgw3pwx4l",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "lt_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "039ldh4wvlnkq7cfxahk0m9hvb90hh2x0dqsqygglbdflxibmia0",
+    "version": "3.6.0",
+    "sha256": "0iyic97rsg5sx9gqadkcwx33zwzzfj1gylxyrrcq88490dij0vxj",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "mk_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "11daxcyapaqskwmfxl57s3hbjaajk79khnafg4k7zshlqpdyvc3p",
+    "version": "3.6.0",
+    "sha256": "1yy3509nfw6xwangha4cgm1az84m31zv1bwicsinil729kn8cb4d",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "mk_core_news_md",
-    "version": "3.5.0",
-    "sha256": "0iky995dql569vg1manz4gv65jgr01nlx0559fljmysiqhq8ax76",
+    "version": "3.6.0",
+    "sha256": "0ds7rmaayrlwmc30xywb6p4lybl0whw5460bl0shbd1l9ihzzw2i",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "mk_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1ghjpk6p5p19l4gichg361191i7xibp5zw0g1hqn87y0x12d20y3",
+    "version": "3.6.0",
+    "sha256": "0j40g9x05zd3z5c7w5s2nq644hqvw30xxlimb170i8022b6filxi",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "nb_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "06pcfcy28r57n9dysjqx6py8r0awwfan4g5s97byl1486h77jkaz",
+    "version": "3.6.0",
+    "sha256": "0941v7lvknqxh7fwgvk5pwlfj2xgvnqqfkfjnkxxq560yx6irlqf",
     "license": "mit"
   },
   {
     "pname": "nb_core_news_md",
-    "version": "3.5.0",
-    "sha256": "05vsaqw4x8swi4yamwlwg4rw7nj3bsyxdq8g5qjhcj0mjdabz6kj",
+    "version": "3.6.0",
+    "sha256": "1zndqaabhx79gm5dzwcqwcknmn4az2j9s4l02nwh1h8ah6cv6sf6",
     "license": "mit"
   },
   {
     "pname": "nb_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "030j0v1csn2q38sy7nfxkx60i8ga7mlkma2f99mlh739j1s4nxaz",
+    "version": "3.6.0",
+    "sha256": "0c5ms4rqwa8q085vyc5i0vnf9z59jbv234r4gdw3rpfhrz1s13lw",
     "license": "mit"
   },
   {
     "pname": "nl_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "0qcfka8ahcdv1y9lz4zsd1q6xlfxajf5qbymg9cabxxyqjzjqwys",
+    "version": "3.6.0",
+    "sha256": "0bb0vsnlij5x4fcb803yvjmvraw0k9kgb514vvhn9sffbw4z0033",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "nl_core_news_md",
-    "version": "3.5.0",
-    "sha256": "1cl3vynhlgkby7cnda1sgxqi8vrcj5amplmm96xhq5nmb6z6b8jx",
+    "version": "3.6.0",
+    "sha256": "0zkscik4c0z88rd7wlz5yvfmp8h3jz9bkdy3xskii0c7ljlmphfq",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "nl_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "16dkiklayp7irc5hwf7qv4pjww6kjg5pd0say25niclrgxfn3482",
+    "version": "3.6.0",
+    "sha256": "1yi32442p51ljq9l4bc60bma853721zrgjsay47jl8s7g46v5g6s",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "pl_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "194mjgbph4xgf7xywwajb0p4l19ww2z2ln7jykhnn2gy3j5dm6pd",
+    "version": "3.6.0",
+    "sha256": "01gw6v15sln4dq37pxia1gb8951rzpwrx2ix91ypyf5cccn4yjd4",
     "license": "gpl3"
   },
   {
     "pname": "pl_core_news_md",
-    "version": "3.5.0",
-    "sha256": "0435glcxzw1axlq8dkqv0wn8nxgav0dpx3pzvx475avxfp4qm1rv",
+    "version": "3.6.0",
+    "sha256": "04f02558mfpwxz1i1r81wbgc2zxhwji446vjmb96z9y5qmy55byf",
     "license": "gpl3"
   },
   {
     "pname": "pl_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1ifl01ncfdph32ij1kl8f74ksjw0xiyszabi6q6pskjmcwhfixp7",
+    "version": "3.6.0",
+    "sha256": "17rk709rb2fhqsbkdrrviq5gnhnj80z1mrahc0racv5q9512ljrw",
     "license": "gpl3"
   },
   {
     "pname": "pt_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "182bl598x65akb368fy2nf4qnq89a8n1hcj2g92n3jwhn6d1xfpw",
+    "version": "3.6.0",
+    "sha256": "1kp9wp3a1ycw4lafrfyxjfdnmcsn8flsgc7s7ggkaq7d6jww21ds",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "pt_core_news_md",
-    "version": "3.5.0",
-    "sha256": "19h8nzx5qfmfcv97sqrzwlv0n45i5yqcngf855djc360mfp2hv69",
+    "version": "3.6.0",
+    "sha256": "06x51mhz9pz28jvw9mbpx3hvcaazgvlr6d21m9lhidbg08i896f8",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "pt_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "19raq2b6q6a3ipxfzg4mdhq2wff9di5ip2mzf48blrj2xp2rjxyg",
+    "version": "3.6.0",
+    "sha256": "0fw5ll5f6h6mfpsnncy750gm0m0120j17pl9jcfp67kyglz28973",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "ro_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "10dc7c94wm3mia3japcsplxsv708q30yrqjml68zrrm5awwk30a7",
+    "version": "3.6.0",
+    "sha256": "0zwdp59ng2qm1q4yl5fvqlcbb630l62wb1z0gwmprf5ykjmw2v5w",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "ro_core_news_md",
-    "version": "3.5.0",
-    "sha256": "1j8321nn8i13gy6n6rlcw7vsf2wnaf2ybiscwif3wrkzvb07113b",
+    "version": "3.6.0",
+    "sha256": "0d0i757w536xgqwf15m46i93c7250p2p02f6q0qvnigxp5c84h6v",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "ro_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "117dyvkdgfrymh8qvdcfrcc6s8pcbnyzg83sib4vjv0nxxfp2xl8",
+    "version": "3.6.0",
+    "sha256": "0zm8cy0hrjqn9fifirq2rkdgbvs107qvz7y8gglxrdxmfxchbplh",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "ru_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "1zdlsvlhcfxg2nvcrqvjyx9qyzjl39xb482qqhn572bv89v35h76",
+    "version": "3.6.0",
+    "sha256": "16h4p19ks6x6d2zciavw4bqy4waj5paar9x5mw7lc4gzs6dwam4j",
     "license": "mit"
   },
   {
     "pname": "ru_core_news_md",
-    "version": "3.5.0",
-    "sha256": "0nqlr2kpbznksh5djc669kcqc61i0ljiazn4z81dblfhxxhv692x",
+    "version": "3.6.0",
+    "sha256": "1rh697vp3kvvrx7nx41jfcbip3sszch80sl4dbr1qlmqwl2mlx8k",
     "license": "mit"
   },
   {
     "pname": "ru_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "0yb0gx8kl5w0f9pkii788vxv9alc0xb08gdfnim0g2givqa5p4fn",
+    "version": "3.6.0",
+    "sha256": "1dhgrcvz4g92gkaikqw28d73lmhzarrr1naas82vvf623wspgvql",
     "license": "mit"
   },
+  {
+    "pname": "sl_core_news_lg",
+    "version": "3.6.0",
+    "sha256": "0lnmjb978szwb8s0d25hxhjlph1pd0s0yrhps8fah16l2idcbkxf",
+    "license": "cc-by-sa-40"
+  },
+  {
+    "pname": "sl_core_news_md",
+    "version": "3.6.0",
+    "sha256": "0315piqv8lprhf27gi69z152ryddvkczbnmpnv7sd5z27k26wbwa",
+    "license": "cc-by-sa-40"
+  },
+  {
+    "pname": "sl_core_news_sm",
+    "version": "3.6.0",
+    "sha256": "0102xzs66rmka11vbnnykl36a9cmrgxl7497vbxmbb2vmrs6sf1g",
+    "license": "cc-by-sa-40"
+  },
+  {
+    "pname": "sl_core_news_trf",
+    "version": "3.6.1",
+    "sha256": "1836lyk7mc5dssmkwr3h7d3fmhh32rcwa40knfbgy1f42bllhxnm",
+    "license": "cc-by-sa-40"
+  },
   {
     "pname": "sv_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "100rf8wv4nf679fvvrnvd67wlx5w5d755ssvk9g76gzalzxywrmz",
+    "version": "3.6.0",
+    "sha256": "040lykksn4qp28957h92wd1lv352zpzps0w87yki4zw4d9vwr397",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "sv_core_news_md",
-    "version": "3.5.0",
-    "sha256": "0ll1i767xb63gqmarxqk7nwg1xn5wjjhrix17hjq03q7rms267mw",
+    "version": "3.6.0",
+    "sha256": "0ag7mbwf6mvhdlzqw5s0pw99a738aml1m7mgshkq8dnjjqfjzlcs",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "sv_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1c0w85xn8lnx394qmmnv3px68w0pha7fxx0qlqa74r2mfi3sv6s7",
+    "version": "3.6.0",
+    "sha256": "15r40r8lsb551jqx9fy37fqs66bibx5p64w8y01kjj3zd1zd86x1",
     "license": "cc-by-sa-40"
   },
   {
     "pname": "uk_core_news_lg",
-    "version": "3.5.0",
-    "sha256": "0hl9xjnxslckc6wvfgkj30r3py8q95yj7mrxdb6m5gvknlq72kp2",
+    "version": "3.6.0",
+    "sha256": "0ixgb6yiljwi3pdq7wrv5mld1vdybq9x044jpsbd0cd5vdfns85r",
     "license": "mit"
   },
   {
     "pname": "uk_core_news_md",
-    "version": "3.5.0",
-    "sha256": "05mg719ra5khm61yr7xhfcsh3apl29s3h2wkq0v87gkyqn13812p",
+    "version": "3.6.0",
+    "sha256": "0k242r27pmsj74jq6324sjl7gagp36rlgqvz08fm293xnvddik4p",
     "license": "mit"
   },
   {
     "pname": "uk_core_news_sm",
-    "version": "3.5.0",
-    "sha256": "1dkbmjbyhf6vsr7c4m4njgi969sfhbdnp73skl3k206dign5qgnz",
+    "version": "3.6.0",
+    "sha256": "00rg0flrbkb76gvjcqbgckmdrrh5pnb7ip3xldbmzkjfiv451h75",
     "license": "mit"
   },
   {
     "pname": "uk_core_news_trf",
-    "version": "3.5.0",
-    "sha256": "02bhvcivalifrxd3vl118799wvg6hgykj31wwfdsgnq68lwc28fb",
+    "version": "3.6.1",
+    "sha256": "0iyg5iq3vy045rcbwgwm1p0hxv0n3w5s1vvb4vq94ia71b6g0fbw",
     "license": "mit"
   },
   {
     "pname": "xx_ent_wiki_sm",
-    "version": "3.5.0",
-    "sha256": "042aszgyzbp5n5bn6lgk1m38zxfl1irbryid5fslgh19b19l8v3x",
+    "version": "3.6.0",
+    "sha256": "1m0s2hi0qdyi09836v08p2il44k065fxxfbmwrh0b91bdrd3bx9d",
     "license": "mit"
   },
   {
     "pname": "xx_sent_ud_sm",
-    "version": "3.5.0",
-    "sha256": "08hqldksllz387d6h3ch95g6rb6ls329hqh0cxyglg9njw9sc97z",
+    "version": "3.6.0",
+    "sha256": "0qbh70k14zaqr9ll87kgp4rycyhsy0h8cqqb3vkg606n105fvhni",
     "license": "cc-by-sa-30"
   },
   {
     "pname": "zh_core_web_lg",
-    "version": "3.5.0",
-    "sha256": "17z7g5my5lyp34prcdqzv6w3cgyb7h5gvq61iwbkzppv0n2kldz2",
+    "version": "3.6.0",
+    "sha256": "14cz413zwjka00ydypsrghap6lvy2a7l4jrgs6b6p7mcd4y2ip2j",
     "license": "mit"
   },
   {
     "pname": "zh_core_web_md",
-    "version": "3.5.0",
-    "sha256": "03qxsxdvxn8l11drzicp53jma6j54gxgi8bw53xvbqr9cajxbqva",
+    "version": "3.6.0",
+    "sha256": "109vbym22k7wm3qwcrv883sc1b9sgji92bzmh41zhz4wli62z566",
     "license": "mit"
   },
   {
     "pname": "zh_core_web_sm",
-    "version": "3.5.0",
-    "sha256": "0n3ajnbiyr56vy0kplm53rb421cxlc12q5f9p5i7icyv14dy4kml",
+    "version": "3.6.0",
+    "sha256": "02ddaj83a06bcq4qnics5xnbpc46cwbvfa8lyh44fybxazla6q8l",
     "license": "mit"
   },
   {
     "pname": "zh_core_web_trf",
-    "version": "3.5.0",
-    "sha256": "0gc4nn7zsng80j2qn8f7y85akls87dng72jkxp9pldav7k8435nb",
+    "version": "3.6.1",
+    "sha256": "18c6gc9h617qqaln1vmx6crl9whf5hhsdlfpsd5rwj4wvhihadih",
     "license": "mit"
   }
 ]

From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 07 Jan 2023 20:36:51 +0000
Message-ID: <201859.c1374603990@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1374603990
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on impact:

```
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
     23 x86_64-darwin
     57 x86_64-linux

afl.x86_64-linux                                                                                                 /nix/store/vy5pilczryrfdimfv9150hk6l53i1bq9-afl-2.57b
cassandra_3_0.x86_64-darwin                                                                                      /nix/store/armz51nmx9v7asgxpra46iv7jv0vrl1m-cassandra-3.0.28
cassandra_3_0.x86_64-linux                                                                                       /nix/store/jjv1jqgzlpn8kqiir1zlzmgq5y49sf30-cassandra-3.0.28
cassandra_3_11.x86_64-darwin                                                                                     /nix/store/raxlw1zspzcwp1vk87m1cwsimapc600w-cassandra-3.11.12
cassandra_3_11.x86_64-linux                                                                                      /nix/store/mpw3670b6issgilh9j1ydafj17i1gbvl-cassandra-3.11.12
cassandra_4.x86_64-darwin                                                                                        /nix/store/3rwd73iq9f9kp9xs79wgn231nljxc6r2-cassandra-4.0.7
cassandra_4.x86_64-linux                                                                                         /nix/store/dihl3srqlgnr042n4psr64svz8vci3yl-cassandra-4.0.7
cassandra.x86_64-darwin                                                                                          /nix/store/raxlw1zspzcwp1vk87m1cwsimapc600w-cassandra-3.11.12
cassandra.x86_64-linux                                                                                           /nix/store/mpw3670b6issgilh9j1ydafj17i1gbvl-cassandra-3.11.12
csound-qt.x86_64-linux                                                                                           /nix/store/1avqb6qq8fkmdj4z0rl167dpr91j4jif-csound-qt-0.9.6-beta3
cvs2svn.x86_64-darwin                                                                                            dist=/nix/store/g8lpx8l4fq02lpkj65rgcakq6qn5f40z-cvs2svn-2.5.0-dist;/nix/store/m21frv078kqkmqjcl2xpvpqpk6bkl66k-cvs2svn-2.5.0
cvs2svn.x86_64-linux                                                                                             dist=/nix/store/ivg20q9q0nay2dwl48p915dvn71dkgi7-cvs2svn-2.5.0-dist;/nix/store/6v9ri7jsjvwcr4269fjw9yk7wzxyg8h0-cvs2svn-2.5.0
dia.x86_64-darwin                                                                                                /nix/store/wk0ig295p4p7sy2bmbblflj4xwvc563j-dia-0.97.3.20170622
dia.x86_64-linux                                                                                                 /nix/store/vnj8f5nwpmlm4fih1vawxlrijnr1m76q-dia-0.97.3.20170622
dictdDBs.wiktionary.x86_64-linux                                                                                 /nix/store/pz3bpapx05x5syc9dcj73kc983y7h153-dict-db-wiktionary-20220420
dictdDBs.wordnet.x86_64-darwin                                                                                   /nix/store/60bplyzrm8sjm082nnycsfzx9qqivrmr-dict-db-wordnet-542
dictdDBs.wordnet.x86_64-linux                                                                                    /nix/store/i0lqvrs8lsf1dz366hnlnmji5hvg36zk-dict-db-wordnet-542
fcitx-engines.mozc.x86_64-linux                                                                                  /nix/store/kxigj2znrfkhbgfh6p8w7f477p24r6as-fcitx-mozc-2.23.2815.102
foundationdb51.x86_64-linux                                                                                      debug=/nix/store/c6026a8yf2hv5arzlx24j7pp1bqcfiir-foundationdb-5.1.7-debug;dev=/nix/store/fswsyx2pksv6nxfa9cxx3pwpf871qhi9-foundationdb-5.1.7-dev;lib=/nix/store/n7a5ank2mh0dghh9qmwza97252pnn312-foundationdb-5.1.7-lib;/nix/store/r9f5nnfd0jlba10720g2pl60c15v3wc8-foundationdb-5.1.7;pythonsrc=/nix/store/glw7bjivmrknx5r0rh8xv98h3ydxsrim-foundationdb-5.1.7-pythonsrc
foundationdb52.x86_64-linux                                                                                      debug=/nix/store/xjajpbdpqbk8vri3vyaa8m7gah4ab32m-foundationdb-5.2.8-debug;dev=/nix/store/pgnv2m1zlg15sf655xmam4nip2g9npj8-foundationdb-5.2.8-dev;lib=/nix/store/2cxsx84msfbpnvvn1696z0hwgb7awslf-foundationdb-5.2.8-lib;/nix/store/9iwf3bf9dqnv4rxspkfzslrcqjav5j88-foundationdb-5.2.8;pythonsrc=/nix/store/97pwqdfx5q7ckgcimxl87z807jp0pdq3-foundationdb-5.2.8-pythonsrc
foundationdb60.x86_64-linux                                                                                      debug=/nix/store/ccrzcanzrs7x7m3yjilhwr6sf61yrgn5-foundationdb-6.0.18-debug;dev=/nix/store/dgmlnbqg7863qhga28lgv1qhciwnb30n-foundationdb-6.0.18-dev;lib=/nix/store/yjrrm5vcymd4f064xx6hmvdzwn25xcvm-foundationdb-6.0.18-lib;/nix/store/4kc309g6b051cphjzd4x9rqgmiw583xn-foundationdb-6.0.18;pythonsrc=/nix/store/fcsydwpsm43351vi3a55vc1jab8pbpr2-foundationdb-6.0.18-pythonsrc
gnome2.gnome_python_desktop.x86_64-linux                                                                         /nix/store/bv5mgjn4gg6h89mi5whyfd0mbs6r7irb-gnome-python-desktop-2.32.0
gnome2.gnome_python.x86_64-linux                                                                                 /nix/store/3ivpkcm4lpsdmlzr827g21dzvbi6jjdl-gnome-python-2.28.1
gnome2.python_rsvg.x86_64-linux                                                                                  /nix/store/bv5mgjn4gg6h89mi5whyfd0mbs6r7irb-gnome-python-desktop-2.32.0
gnubg.x86_64-linux                                                                                               /nix/store/ma8jvqzc2m6c3sn90gsxq3b0789mgm8p-gnubg-1.06.002
hexio.x86_64-linux                                                                                               /nix/store/dgnx4fcdkn3scji4wpivf14hscrikv03-hexio-1.0-RC1
linuxKernel.packages.linux_4_14_hardened.hyperv-daemons.x86_64-linux                                             bin=/nix/store/l07r67v2y3z9qpyraxyjv3ypjwv9yy33-hyperv-daemons-4.14.302-bin;lib=/nix/store/c1p45h2shg1z67dx2m1kfshqlx4zmid9-hyperv-daemons-4.14.302-lib;/nix/store/ry8qfgp4d1r9lzh8w4rkb4z7nb15h7p8-hyperv-daemons-4.14.302
linuxKernel.packages.linux_4_14.hyperv-daemons.x86_64-linux                                                      bin=/nix/store/y0nwk5mjicpgax6pscidd9xpliiya8my-hyperv-daemons-4.14.302-bin;lib=/nix/store/4igh62f9l14yp5j61dbpcjcz8psvwwkv-hyperv-daemons-4.14.302-lib;/nix/store/6f9mrim50jcsd5k07zmslczql9sis1zh-hyperv-daemons-4.14.302
linuxPackages_4_14_hardened.hyperv-daemons.x86_64-linux                                                          bin=/nix/store/l07r67v2y3z9qpyraxyjv3ypjwv9yy33-hyperv-daemons-4.14.302-bin;lib=/nix/store/c1p45h2shg1z67dx2m1kfshqlx4zmid9-hyperv-daemons-4.14.302-lib;/nix/store/ry8qfgp4d1r9lzh8w4rkb4z7nb15h7p8-hyperv-daemons-4.14.302
manta.x86_64-darwin                                                                                              /nix/store/mnsbhyn6w4dpl6d2djgdq4sijzbgm2yw-manta-1.6.0
manta.x86_64-linux                                                                                               /nix/store/g3y0q0mygl9lwpz7yvp8p0ns4a1sxyci-manta-1.6.0
neard.x86_64-linux                                                                                               dev=/nix/store/q5ycj0yhccz14h1a7whkpyh6z0xh2mkm-neard-0.18-dev;/nix/store/823dcmjz6937m3cv6jsqxrw2kd7j8wq8-neard-0.18
neuron-full.x86_64-linux                                                                                         /nix/store/ac1a19b1r9w79570xw57y68shcpmrjrn-neuron-mpi-7.5
palemoon.x86_64-linux                                                                                            /nix/store/zqzgpwc2bqhhdjwi8slijzq24s11hj4j-palemoon-31.4.2
pam_usb.x86_64-linux                                                                                             /nix/store/2j0mqjbvc6hf1cd6203ny5sqmf1ri1m0-pam_usb-0.5.0
platypus.x86_64-darwin                                                                                           /nix/store/wq56zwdqmg71jwl7c3xvb5w4j78b3w44-platypus-unstable-2018-07-22
platypus.x86_64-linux                                                                                            /nix/store/ymv6psp65cjz4nv989w3v9193m4zxna2-platypus-unstable-2018-07-22
proxysql.x86_64-linux                                                                                            /nix/store/n4k7ksqgav8xxdmwbdrfm1jz61w8yxvi-proxysql-2.4.5
pypy27.x86_64-darwin                                                                                             /nix/store/pp2zffv1rsj5b70i2jiazl51bsbd59zw-pypy-7.3.9
pypy27.x86_64-linux                                                                                              /nix/store/bcz34q81d7lrvbyp1kwl7zh08iqh9h2s-pypy-7.3.9
pypy2.x86_64-darwin                                                                                              /nix/store/pp2zffv1rsj5b70i2jiazl51bsbd59zw-pypy-7.3.9
pypy2.x86_64-linux                                                                                               /nix/store/bcz34q81d7lrvbyp1kwl7zh08iqh9h2s-pypy-7.3.9
pypy37.x86_64-darwin                                                                                             /nix/store/zi0j3gcn1d8amq0iqq730s5lnn7jncl1-pypy3-7.3.9
pypy37.x86_64-linux                                                                                              /nix/store/nr5skaix6frjj4lqrgnb30avpk7bl4jb-pypy3-7.3.9
pypy38.x86_64-darwin                                                                                             /nix/store/pwjc4kk1s8fric73y0vynqih02yfl2hv-pypy3-7.3.9
pypy38.x86_64-linux                                                                                              /nix/store/2f7m67n4x3c6pwk4jla485p86y5rbvii-pypy3-7.3.9
pypy39.x86_64-darwin                                                                                             /nix/store/63x77055ff1lldyjln51aa4p5hw8hif6-pypy3.9-7.3.9
pypy39.x86_64-linux                                                                                              /nix/store/lx6znby4sy0r3lgv2i41zkl49h90r5rh-pypy3.9-7.3.9
pypy3.x86_64-darwin                                                                                              /nix/store/63x77055ff1lldyjln51aa4p5hw8hif6-pypy3.9-7.3.9
pypy3.x86_64-linux                                                                                               /nix/store/lx6znby4sy0r3lgv2i41zkl49h90r5rh-pypy3.9-7.3.9
pypy.x86_64-darwin                                                                                               /nix/store/pp2zffv1rsj5b70i2jiazl51bsbd59zw-pypy-7.3.9
pypy.x86_64-linux                                                                                                /nix/store/bcz34q81d7lrvbyp1kwl7zh08iqh9h2s-pypy-7.3.9
python27Full.x86_64-darwin                                                                                       /nix/store/h7j8l0fqrza2qx5bxg1pha60z15rk5rx-python-2.7.18.6
python27Full.x86_64-linux                                                                                        /nix/store/ykn6m555v6rhh28aws5kvh91zf5v55hr-python-2.7.18.6
python27.x86_64-darwin                                                                                           /nix/store/9zw0lfp8gb147h8naa9rh1dc4anpa5li-python-2.7.18.6
python27.x86_64-linux                                                                                            /nix/store/srrxbcf4bsjqzr2k44jml0rhkwz04h9k-python-2.7.18.6
python2Full.x86_64-darwin                                                                                        /nix/store/h7j8l0fqrza2qx5bxg1pha60z15rk5rx-python-2.7.18.6
python2Full.x86_64-linux                                                                                         /nix/store/ykn6m555v6rhh28aws5kvh91zf5v55hr-python-2.7.18.6
python2.x86_64-darwin                                                                                            /nix/store/9zw0lfp8gb147h8naa9rh1dc4anpa5li-python-2.7.18.6
python2.x86_64-linux                                                                                             /nix/store/srrxbcf4bsjqzr2k44jml0rhkwz04h9k-python-2.7.18.6
python310Packages.foundationdb51.x86_64-linux                                                                    dist=/nix/store/cc3sv5469frsg8m8lpnfdcdz0qibiiwm-python3.10-foundationdb-5.1.7-dist;/nix/store/5m9nq4rx60wkxyzrra1h7ws6p7h9iv4r-python3.10-foundationdb-5.1.7
python310Packages.foundationdb52.x86_64-linux                                                                    dist=/nix/store/5z8mvbpiq70i6kfzq3x95mw2qzd43kzk-python3.10-foundationdb-5.2.8-dist;/nix/store/8bz658sa2hxcgysm5kb4aqcn0q97v0ww-python3.10-foundationdb-5.2.8
python310Packages.foundationdb60.x86_64-linux                                                                    dist=/nix/store/hmwjdggvkkmg33lgy27vp527ih7kzz0a-python3.10-foundationdb-6.0.18-dist;/nix/store/0hpqwd32xalviz6pl3dvjf89qh5qk2bd-python3.10-foundationdb-6.0.18
python39Packages.foundationdb51.x86_64-linux                                                                     dist=/nix/store/qnfpsgwmdpfgvwk4glgr93z9bkxgjwan-python3.9-foundationdb-5.1.7-dist;/nix/store/sgr86c2p1gjr37z3hvrwxwnplraqs06h-python3.9-foundationdb-5.1.7
python39Packages.foundationdb52.x86_64-linux                                                                     dist=/nix/store/yf5d17kiyrgcjc3rn6ck0v2jkir1lblp-python3.9-foundationdb-5.2.8-dist;/nix/store/slbi2h5vkh5nck76vcf72hs0fcjiss56-python3.9-foundationdb-5.2.8
python39Packages.foundationdb60.x86_64-linux                                                                     dist=/nix/store/5zcsj9182zhr1qnpdv4f17apiiclpf18-python3.9-foundationdb-6.0.18-dist;/nix/store/m6dqk2rd30rx9zvlwfyj1qc6sv93l3p2-python3.9-foundationdb-6.0.18
python-qt.x86_64-linux                                                                                           /nix/store/hks9n3lz64szxchnzvdk714ypq58ml13-python-qt-3.2
rabbitmq-java-client.x86_64-linux                                                                                /nix/store/cfw9sbn4ahxk91g0n4irmhdmncp2phwx-rabbitmq-java-client-3.3.4
rethinkdb.x86_64-linux                                                                                           /nix/store/qh1hfl6x0w0ba87b2gn1vcgfkysi3ic1-rethinkdb-2.4.1
retrofe.x86_64-linux                                                                                             /nix/store/fgv47zs5lydsa904h6jrpi0652gix7al-retrofe-0.10.31
storm.x86_64-darwin                                                                                              /nix/store/i2ci3sfwhg30a4b67qfa5i8ba9hsrls7-apache-storm-2.4.0
storm.x86_64-linux                                                                                               /nix/store/ck4dj3kkll3knb31bp7y53h7g10vlbav-apache-storm-2.4.0
strelka.x86_64-linux                                                                                             /nix/store/0k3g3liy63lrwhc4cgzq477j59njhy7p-strelka-2.9.10
tests.writers.x86_64-darwin                                                                                      /nix/store/gjz9375q85k9kh3h8l2advivpwrh79vh-test-writers
tests.writers.x86_64-linux                                                                                       /nix/store/1maz0lfa2y2mh87gxif331pxcmckjfrg-test-writers
trustedGrub-for-HP.x86_64-linux                                                                                  /nix/store/hpfgvqf12kn38khybhbljr90grhvniy1-trustedGRUB2-1.2.1
trustedGrub.x86_64-linux                                                                                         /nix/store/k8ymxcmdpk9lwzysnsfrw422l71r8fms-trustedGRUB2-1.2.0
xtrlock-pam.x86_64-linux                                                                                         /nix/store/61gjjmjnhg7kc4345ni8hf5rmn0dk1v7-xtrlock-pam-3.4-post-20150909
z3_4_4_0.x86_64-darwin                                                                                           /nix/store/siwg79h2zm3prh6i7hq9m2ifpgc71ps8-z3-4.4.0
z3_4_4_0.x86_64-linux                                                                                            /nix/store/1c4b3ragvjm1p6hbf4a299jj7az7az1y-z3-4.4.0
```

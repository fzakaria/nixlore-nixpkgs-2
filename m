From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Tue, 21 Mar 2023 23:52:40 +0000
Message-ID: <222376.c1478737731@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478737731
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to say this will work...
```
➜  terraform-providers git:(terraform-providers-scalr) ✗ nix-build -E 'with import <nixpkgs> {}; recurseIntoAttrs (callPackage ./default.nix {})'
this derivation will be built:
  /nix/store/d0iskwla2pms4n4iwdrlgqd7qwzf8fb2-terraform-provider-scalr-1.0.4.drv
building '/nix/store/d0iskwla2pms4n4iwdrlgqd7qwzf8fb2-terraform-provider-scalr-1.0.4.drv'...
unpacking sources
unpacking source archive /nix/store/496ywa3yfqjfax9c5zhp18f18kwwz33d-source-v1.0.4
source root is source-v1.0.4
patching sources
configuring
building
Building subPackage ./.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l3q7ai4a6gx82i5ndhpzqm6n8f0wwlbw-terraform-provider-scalr-1.0.4
shrinking /nix/store/l3q7ai4a6gx82i5ndhpzqm6n8f0wwlbw-terraform-provider-scalr-1.0.4/libexec/terraform-providers/registry.scalr.io/scalr/scalr/1.0.4/linux_amd64/terraform-provider-scalr_1.0.4
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/l3q7ai4a6gx82i5ndhpzqm6n8f0wwlbw-terraform-provider-scalr-1.0.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/l3q7ai4a6gx82i5ndhpzqm6n8f0wwlbw-terraform-provider-scalr-1.0.4
stripping (with command strip and flags -S) in  /nix/store/l3q7ai4a6gx82i5ndhpzqm6n8f0wwlbw-terraform-provider-scalr-1.0.4/libexec
/nix/store/ya6faz7l6j68bs0d03r9afkx9c7rrpn0-terraform-provider-aci-2.6.1
/nix/store/2qq2fqhwhbr0k9myb6p927bx6zlhqpfi-terraform-provider-acme-2.13.1
/nix/store/vkliy3xygk6asyrxhnhz8h6jk5rn57sj-terraform-provider-age-0.1.1
/nix/store/vd2h55dhz9pyzr4p9xi7wbcmh3xq5vn0-terraform-provider-aiven-4.1.1
/nix/store/pwf5ang7zchd12vza43gs80vniksp8l2-terraform-provider-akamai-3.4.0
/nix/store/j9cks6g6vcfpgv9v3lr3z7bgk95032dv-terraform-provider-alicloud-1.201.2
/nix/store/l4bv5y3kq91dx564hgpqhyzr8v83chc6-terraform-provider-ansible-1.0.4
/nix/store/9agdnzzdb4ajddw50mk3ndws7wajk7i5-terraform-provider-archive-2.3.0
/nix/store/rfp0iw48y8mz03cdl5vzbj5w6n3f7ydg-terraform-provider-argocd-5.0.0
/nix/store/9mcsbl17l01psdpymhalz2gk2bwm9vpk-terraform-provider-auth0-0.45.0
/nix/store/9zwxdx2dgs5q6hwfyhw681fn4n14wa77-terraform-provider-avi-22.1.3
/nix/store/vrg9vvpapibhzh7kwn3byfpb9iyw7bj1-terraform-provider-aviatrix-3.0.2
/nix/store/f6ac9ab2a0w6ddmb8v2xbvwxhmjgk706-terraform-provider-aws-4.59.0
/nix/store/zkxvsnlp2hj4gnq74dwp8878p2pzkbii-terraform-provider-azuread-2.36.0
/nix/store/pw3pb4b19bah9swg4rdv77wwfwmgkj50-terraform-provider-azurerm-3.48.0
/nix/store/5ha321x5hw31ld16ndjczwzk1vqyl45p-terraform-provider-azurestack-1.0.0
/nix/store/2iq8yh3ilgz07m78qggp2mwkp096nfw9-terraform-provider-baiducloud-1.19.5
/nix/store/pp1waqzkhyw72fq40s2xwm2nbww56ld4-terraform-provider-bigip-1.17.0
/nix/store/nlmw4pnvgak20138qwcwn5khwpbrwv7f-terraform-provider-bitbucket-2.30.2
/nix/store/a6xi3rml4rgp1v4naq7mak6mdz3qg5yl-terraform-provider-brightbox-3.2.1
/nix/store/bjpk6vqp2cshjvjmllc4cqfxi5c0k6ym-terraform-provider-buildkite-0.11.1
/nix/store/m9br0advwmpw6v9ajsp893df9hmldlbm-terraform-provider-checkly-1.6.5
/nix/store/snbjh1ivbnac4fmkfb9ib2dsp7b08qb0-terraform-provider-ciscoasa-1.3.0
/nix/store/2caayngb9k6n2zn8b68876f7zrdqd64k-terraform-provider-cloudamqp-1.24.1
/nix/store/wfy41gs603yxih7bcz301h0zj02l482b-terraform-provider-cloudflare-4.1.0
/nix/store/xdvlyhy6i8g12rchgz55lhgysm90zcm0-terraform-provider-cloudfoundry-0.50.5
/nix/store/giphr9ylcl26rmkir2y176smlpjwi81c-terraform-provider-cloudinit-2.3.2
/nix/store/fgnsv4j7kjnmaxjq906dxjamkmqcpk58-terraform-provider-cloudscale-4.1.0
/nix/store/yvdx84jfkp760h6x3brs28xd09d6c447-terraform-provider-constellix-0.4.5
/nix/store/wfzp6qmhkj6afn5yl982xa0kk52ik3d4-terraform-provider-consul-2.17.0
/nix/store/k0av51cl4naxv37hrf2y5hrdc46f534z-terraform-provider-ct-0.11.0
/nix/store/nzpma3qnk2wal99b4zn7587m1vdrjpcg-terraform-provider-datadog-3.22.0
/nix/store/iw31x53fqbjmqiqkmmwix71k1mn569rf-terraform-provider-dhall-0.0.3
/nix/store/zfwj74fkvl1zid0lwwplsz8fcycs5xhb-terraform-provider-digitalocean-2.26.0
/nix/store/winh3q413ajdzi7xm29ggnl7yakn9jii-terraform-provider-dme-1.0.6
/nix/store/xzg450zx88f7kg4wf42s21yx1rbywiva-terraform-provider-dns-3.2.4
/nix/store/bpid10ci6c0p8i56nbkrsla28a9vqv6w-terraform-provider-dnsimple-0.16.2
/nix/store/qvk6nzdzkj28ixb4blfyc2f1pcxqsdgv-terraform-provider-docker-3.0.2
/nix/store/wn28dl0z8xg1ryjn0xsap98657sw2wjp-terraform-provider-elasticsearch-2.0.7
/nix/store/9jng6w9sgj10y57aap35v62j439q05hl-terraform-provider-equinix-1.13.0
/nix/store/ksfd8c34pa25c4lf6a29mijsdvj3hzyc-terraform-provider-exoscale-0.46.0
/nix/store/a1x4hz0bqdivy8raj5xv5dl7yaq758aw-terraform-provider-external-2.3.1
/nix/store/kjnl05xh84d73jffqx42i3smpbyqxybm-terraform-provider-fastly-4.1.0
/nix/store/6d36kdpd0xcl6nc1iiicqijd3bnqw4sj-terraform-provider-flexibleengine-1.36.1
/nix/store/grhbjhidzgmdwkm79ylaf8xxfji0g4n6-terraform-provider-fortios-1.16.0
/nix/store/m1j5rcpbflizrdxavi40z2jjqi65sgzz-terraform-provider-gandi-2.2.3
/nix/store/rbjcc8ja3vz8sw1gxzpk81wz27c9djfh-terraform-provider-github-5.18.3
/nix/store/v300grfcq751qsq1dhk7553fdxdm9jnm-terraform-provider-gitlab-15.9.0
/nix/store/4lb5pfwjanzbf3rcjwscaqmh5a5ffsc7-terraform-provider-google-4.57.0
/nix/store/73a2aj301nb0m7n1nibbkam5xk9fsvg1-terraform-provider-google-beta-4.57.0
/nix/store/kjf57hifw1jj3zv2qmhcagaz88wkz4kd-terraform-provider-googleworkspace-0.7.0
/nix/store/6wphszgdg1m733mz0ww76b34lnq493da-terraform-provider-grafana-1.36.1
/nix/store/x0q5m1k658djrdmafmxc87w0bx7yfb2s-terraform-provider-gridscale-1.18.0
/nix/store/ynxn2xja45nad2rjzcxqdgc37w1v5lhv-terraform-provider-hcloud-1.36.2
/nix/store/zyfzb1sf5phc3m47fk0nvcdk3vzqlq7n-terraform-provider-helm-2.9.0
/nix/store/n5w6mm9s3mv47377fxala42n26gd915v-terraform-provider-heroku-5.2.0
/nix/store/k9cqcj7w2qyyh08mjr6g4k2khv7fl49a-terraform-provider-hetznerdns-2.2.0
/nix/store/bgxv869x5f0n5n9cz9cqzpjgnin16ccq-terraform-provider-htpasswd-1.0.4
/nix/store/gi7n3a7gw6a51idqsz7k919v2dwi1lzl-terraform-provider-http-3.2.1
/nix/store/rlgrpvr0jzq0s6xi2mr1j5bjw3k80xw0-terraform-provider-huaweicloud-1.46.0
/nix/store/1n5qrsa36wrrqnlrafafyy70vg86xlb5-terraform-provider-huaweicloudstack-1.3.0
/nix/store/xwxmzl5h3svmbs5ilyrxmrxrsj5pm85h-terraform-provider-hydra-0.1.2
/nix/store/xkpc8qr7219fb952r55cdvjsk046v5xl-terraform-provider-ibm-1.51.0
/nix/store/r7spmrz61qr7cfh8m2f3g1dnm3vr7jgf-terraform-provider-icinga2-0.5.0
/nix/store/0mqlkd0d8y24pp5acf0zkb3f7vs3rbwr-terraform-provider-infoblox-2.2.0
/nix/store/dl8h3asy7rrd5ihknmfdk3f4nj6vz1rb-terraform-provider-kafka-0.5.2
/nix/store/8qnhhs1q0dziwwsasl7raqm7xm7qgkld-terraform-provider-kafka-connect-0.3.0
/nix/store/g7x7862kd6w07qb141vf67qwqsvqc62m-terraform-provider-keycloak-4.2.0
/nix/store/yfc2nlq2fig54qmhx74k9ljx7zk904pz-terraform-provider-ksyun-1.3.68
/nix/store/m39mc05lnmwgwq9cnl92i760d7cg9v6f-terraform-provider-kubectl-1.14.0
/nix/store/yjm1pzy93b70rif56g4d4rw4ap3327ff-terraform-provider-kubernetes-2.18.1
/nix/store/nrdic88icw9c4202d84dgmzvmz7c8q71-terraform-provider-launchdarkly-2.12.0
/nix/store/1j31q8dhxg4dl7zn7g5xj27a8hpkdhbg-terraform-provider-libvirt-0.7.1
/nix/store/1znkd8njgzf7mas05gcz1hzgnbw6swja-terraform-provider-linode-1.30.0
/nix/store/sidi9hnadmrdva5l502kkqb5cdy2hfv0-terraform-provider-linuxbox-0.4.3
/nix/store/vjjrrg54xqjacng5szja5gm5f0kaaync-terraform-provider-local-2.4.0
/nix/store/v018p08rca5ldpi8x705pbh7l3vwmpcl-terraform-provider-lxd-1.9.1
/nix/store/6cfk9cr6xb1bbpz0jzd1jgx7irqh6ff9-terraform-provider-mailgun-0.7.4
/nix/store/kb4fqzcaidmqxchy6rlprbdfb73mdc5q-terraform-provider-matchbox-0.5.2
/nix/store/j0piab9lfnvq6326fy5zdiyvy1w6jix4-terraform-provider-metal-3.3.0
/nix/store/p85f84g3lbxvmmmb17zjk451hg9bjfrd-terraform-provider-minio-1.13.0
/nix/store/08q0pd1hghma2slv6wk1p5jrj17v1kk0-terraform-provider-mongodbatlas-1.8.1
/nix/store/39bxb99bjma9rgp651x5jfhc5zn280rx-terraform-provider-namecheap-2.1.0
/nix/store/2bwfkchz12ih3z9w9lq09601fbqs0mml-terraform-provider-netlify-0.6.12
/nix/store/wbrsclz3jwz2x92cbd6hw44x2pnfdnzh-terraform-provider-newrelic-3.17.1
/nix/store/65d4zwpraw5z03f15mpha28b8gppqyr0-terraform-provider-nomad-1.4.19
/nix/store/0bjxnpphsjbrjzqxs1w98z6hkvjnv7qb-terraform-provider-ns1-2.0.2
/nix/store/8q6dp82rbqxh3aywdajwbz65j35xfd87-terraform-provider-null-3.2.1
/nix/store/kz51ba94ism93l64vwmnp6ybx7cvni3n-terraform-provider-nutanix-1.8.0
/nix/store/0hh8v69wrrxzhzbzc62l8dasvc4cis1s-terraform-provider-oci-4.112.0
/nix/store/jh9kjl70bgi1rxmw5wl3czn9ql9rli4c-terraform-provider-okta-3.44.0
/nix/store/ymqhl8nqyfjh40819wkqmgj5nflbrh99-terraform-provider-oktaasa-1.0.1
/nix/store/g7y22bk3798lxlsw41hy4pb3d2rhzvps-terraform-provider-opennebula-1.1.1
/nix/store/n1p91r1sr0hl190rx6pwnh9d4bbri93h-terraform-provider-openstack-1.51.0
/nix/store/2ky8rwgcf4chy6qhazr7c1kbjai1rdlv-terraform-provider-opentelekomcloud-1.33.2
/nix/store/a3xb4is85kywfqvmw29s7pi3lrvqhvav-terraform-provider-opsgenie-0.6.20
/nix/store/213z8b1gsqmccms4fjyi2l6jylhjnwhr-terraform-provider-ovh-0.28.1
/nix/store/lc763pbvsiqbx09nzzvwmaw1wzfwnqf6-terraform-provider-pagerduty-2.11.2
/nix/store/s0xcm5ms8n3wn8cbjdln3vym09qhnc9v-terraform-provider-pass-2.0.0
/nix/store/f2ii9qqmciyj2dhf3slih9h0gfjfbwwb-terraform-provider-postgresql-1.19.0
/nix/store/5ghgqihc1yvbfsqcsnv3awq3vslbkw27-terraform-provider-powerdns-1.5.0
/nix/store/yn8dbczjgk5180r6fpxxmxilx43pxdpx-terraform-provider-rabbitmq-1.8.0
/nix/store/0s41s1lj39648szh1z2a5lzvyiqb4zid-terraform-provider-rancher2-1.25.0
/nix/store/ppgarg5vvykldrxy56891m4kkrlpw1qc-terraform-provider-random-3.4.3
/nix/store/bl4lmylrv4d269f3k48ci342prp2icl4-terraform-provider-remote-0.1.1
/nix/store/4i5dbgnr1h7mz4rnvzy0jcch99rb4xfc-terraform-provider-rundeck-0.4.3
/nix/store/xx9lh11nihzkc2swbf3rnxs0d6qjjr65-terraform-provider-scaleway-2.13.1
/nix/store/l3q7ai4a6gx82i5ndhpzqm6n8f0wwlbw-terraform-provider-scalr-1.0.4
/nix/store/2z8b7s0mv95fbxl58s464yj318zsj50z-terraform-provider-secret-1.2.1
/nix/store/yvyqyksd89srvd4nx6d57yawmcfkwdwg-terraform-provider-selectel-3.9.1
/nix/store/hbmqjr2vx2fwpfys3xv8vsbvvk4jb929-terraform-provider-sentry-0.11.2
/nix/store/kxp1m9rzgsw3mhgzrypvfr3dfvga59qj-terraform-provider-shell-1.7.10
/nix/store/yl6yb75g216106dmqnb4jw75ryhmllx6-terraform-provider-signalfx-6.23.0
/nix/store/nc1af7hr1xwis6pcypaicy1g3hsdhih6-terraform-provider-skytap-0.15.1
/nix/store/7aj1bc7x1808fxg0x9fzhmrx8z7grwng-terraform-provider-snowflake-0.58.2
/nix/store/rn6iakn3xzyls1b07r6jf0m5p4j4ndcr-terraform-provider-sops-0.7.2
/nix/store/7fa0fc5j5i63crfnybmwjh5y5r8mp72n-terraform-provider-spotinst-1.106.0
/nix/store/9vf80vvzipvk4n9by24rb6z4zfwq3l9y-terraform-provider-stackpath-1.5.0
/nix/store/gxddig86h2a3sijz9lp7i5akwz425wrf-terraform-provider-statuscake-2.0.6
/nix/store/v53l5aq2c9gkjzivdb30vnrw7n1jw175-terraform-provider-sumologic-2.21.0
/nix/store/yb14ljvy3k47ax8mdyypi281q15jr46l-terraform-provider-tailscale-0.13.6
/nix/store/89nz5xh9n66wkkk8q8j37ibba47y7mr7-terraform-provider-talos-0.1.2
/nix/store/ff9rqbx6v9l9wnmz0prc5nzmx361g7ab-terraform-provider-tencentcloud-1.79.17
/nix/store/740wdrmg3d4vphm5ji4f5n5dkkrfc0h7-terraform-provider-tfe-0.42.0
/nix/store/7byzmfj6amm4dwhk0vy9rw8famka6sd5-terraform-provider-thunder-1.1.0
/nix/store/18389js7dx6cfvmzqr3rizfqphh0srpv-terraform-provider-time-0.9.1
/nix/store/gi4lj7fb925win5l2di823x68zpdmxbf-terraform-provider-tls-4.0.4
/nix/store/0jcbzmakacg1lxh6ayzx0p737daiidmn-terraform-provider-triton-0.8.2
/nix/store/6h23mdv0nssdcz9ann4p6rcgydgswnix-terraform-provider-turbot-1.9.1
/nix/store/i716rx07ma95688ynn3qnm6cjcbyrvfk-terraform-provider-ucloud-1.35.1
/nix/store/pf4y64zf9qnxplfah7bvkbw49h3jspxs-terraform-provider-utils-1.7.1
/nix/store/k8xqplv6q41h0za454khbh4vkf9vif7m-terraform-provider-vault-3.14.0
/nix/store/8vyvpibf584fk0bczgrvnyzz9zsfbal4-terraform-provider-vcd-3.8.2
/nix/store/fp54bic61815j881y5ivlfr4qk8sqcvg-terraform-provider-venafi-0.16.1
/nix/store/s93zw12wkd9yasyxcm3nvxhy74wj21sf-terraform-provider-vpsadmin-1.0.0
/nix/store/hzz2jq95d419hmj41mjg8gj33lmkbr54-terraform-provider-vra7-3.0.7
/nix/store/y11fav90lypppwg0gc68wibzv13bf1rr-terraform-provider-vsphere-2.3.1
/nix/store/r779p32cxzsmlyrfnr9ww2sdaisxv9cr-terraform-provider-vultr-2.12.1
/nix/store/d89q2izqgfx4x7d5q2zndmdgnc61m9xn-terraform-provider-wavefront-3.4.0
/nix/store/j93ip4rfc9pfpdw6zxghmk7zwqdqkx2m-terraform-provider-yandex-0.87.0
```

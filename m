From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyinstrument: 5.1.3 -> 5.1.4
Date: Sun, 29 Nov 2026 00:42:50 +0000
Message-ID: <594728.c7248300450@nixpkgs.nixlore.dev>
In-Reply-To: <594728@nixpkgs.nixlore.dev>
References: <594728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594728#issuecomment-7248300450
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129004250.JhFcyNY3813Tswm78DxKNBrAmycVF4s_JLKZANGC1ik@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594728`
Commit: [`d2dd688e61ee35f6495e4ab617daca11ff28af59`](https://github.com/NixOS/nixpkgs/commit/d2dd688e61ee35f6495e4ab617daca11ff28af59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2dd688e61ee35f6495e4ab617daca11ff28af59..pull/594728/head))
Merge: [`919be439add27d5cf503ea6eb46497ba9ad92945`](https://github.com/NixOS/nixpkgs/commit/919be439add27d5cf503ea6eb46497ba9ad92945)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204712647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ipgszy5iymkii0d3579mgc5fnzd24zbk-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/s6g9dphxnys7d05lf1g1wfnys1pd4w8f-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/mxidrc4jlsx6nh3i71yvgz66zq7lfmkx-python3.14-netbox-security-1.6.9 \
  /nix/store/9l6h9mxj29bwpm7xlpca9qqyncp2wfhd-python3.13-pyinstrument-5.1.4-dist \
  /nix/store/1v2a6a7bb7jmi1js1mc9d8s1i6nd28b0-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/53jcbs9ysaiqml4870wgfm5a9iyhd93l-python3.14-netbox-documents-0.8.7 \
  /nix/store/m5id1jg6s5153cxs7phzdhvgx09143yg-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/lcpgijx7ypbbjndb1sjwpz3x77yadr5b-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/6acy30mv2axym5iandrp1v4ps0a9gv2f-python3.14-netbox-topology-views-5.0.3-dist \
  /nix/store/gpv19m82hasag4fi9h8z4fmr23bryyqy-python3.14-netbox-fms-0.5.1 \
  /nix/store/bc3pr3ia4p3083rgcrn80ai7xh3amsjv-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/mxhqwrk44qjqymj7h8i44sq9p9hfpa37-python3.13-strawberry-graphql-0.319.0-dist \
  /nix/store/inz63yy38bd21gqs4irg6hhndvh9636a-python3.14-netbox-bgp-0.20.2 \
  /nix/store/562xbj22fbms35w44a6bqj0ajjslybkw-python3.13-strawberry-graphql-django-0.86.5-dist \
  /nix/store/pzfvsassbqr3cy2fnxb8dhjdsfakf218-python3.13-coffea-2026.11.0 \
  /nix/store/04jy3lggnh1dxgb2p27jf1z4azamy3dv-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/q2kg8i8w0rj5fhlaasm45vgzlr56dqsx-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/g1w8ahffz4f9pq4iqb5chx26yx82sqp4-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/bhx1h0gmymv50s0mgp9xhwlrwwvb3j88-python3.14-netbox-secrets-3.2.0-dist \
  /nix/store/gq5c0s18zpvc930pxzlvpifpkpibbivq-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/kvrcrcx87dzbswb4nn36ys9vairj68h5-python3.13-pyinstrument-5.1.4 \
  /nix/store/gvsnyyncc872lmwqv4zkv1xv03nrf59a-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/n7d9xp21xy3ms9cb1n244bwdrgpfidnv-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/sqd6nfsn1i0wsvd9gkgggjny2xidfg0j-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/fihsdp2f0z173pcwnkwg6qirydx0bly4-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/c30x8g7si6s8y2yjs6rjw7mwslfrshqp-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/2zwmgm6vszmsrffz2qv3n8s0szz1kpi2-python3.14-netbox-lists-4.0.4 \
  /nix/store/9asvbdkq9r2f1z4ib9jciimjhk3v3brk-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/cj2bv68iqi2wqhrdj4zbbma83p7f3cqn-python3.13-coffea-2026.11.0-dist \
  /nix/store/81fsmfa92f8hm66iw261z49626fdzwfh-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/qx7maixr4hzwda1qsai4lfv15qpxbwll-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/05z1dl7r7aw23mw1klf9r5ws1hxcj6vb-python3.14-strawberry-graphql-django-0.86.5 \
  /nix/store/pcsffzzqnmsgmlfvmqw4pzcz95b0hx7n-python3.14-pyinstrument-5.1.4 \
  /nix/store/b8sv3zxc3hs9l076fmkyggz42248104x-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/06v2csm6ha112qzkl13qc4a9gz91kmrn-python3.13-strawberry-graphql-django-0.86.5 \
  /nix/store/cr91p3vj5adbp41ff8qdc7q0jkn8l2bv-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/75v8cjcjvxm00c117jslmmw48ksn8li2-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/74fj9f7h39yg2j8nlx5vgv696das11k1-python3.14-netbox-notices-1.4.0 \
  /nix/store/dv2grmzpshnw4zvi606j32mck8r3zwbp-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/799mnrvksymjzfzj96f03b1gkgp1gd4r-python3.14-strawberry-graphql-0.319.0-dist \
  /nix/store/7s7b7kk6lcm022dzj8jinngf71ijh9ky-python3.14-netbox-documents-0.8.7-dist \
  /nix/store/d13gnmisb93xh9b0hhxlxks3g50hkmq9-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/gs0690pdr6fgkdyf3sl127qqq6j2ap0j-python3.14-netbox-sqids-0.3.0 \
  /nix/store/fib4yc4vdjsp35346hb2a6f6apigac39-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/lf63ifd5dqyvc6ihk8s7x3s6sncs7iyr-python3.14-netbox-topology-views-5.0.3 \
  /nix/store/di7gvsih1x7qhvp9w92qym1xi9w92ls7-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/hllm1w8ri30rbm58c66cla1mfcmrxd69-python3.14-coffea-2026.11.0 \
  /nix/store/i3mpmilsgqv0b0qakq1vclrx9qrg8gqa-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/avjl3d7qvngw6jx04hr5jwdd635p1z36-python3.14-netbox-secrets-3.2.0 \
  /nix/store/jf4maj2yk3hcwhj8yqy4m6ybb57cbcvl-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/imwz6b2sw3qy74x1410xd0svk1naqrlm-python3.14-coffea-2026.11.0-dist \
  /nix/store/xnsncp39s9cvyi3isrd622rl8qb35vjf-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/sa5lxsy9fpvybbgn9hd036ga7p5sksvk-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/0i681ifh2dzfnkc6ik86d5zknbnxnmbk-python3.14-netbox-facts-0.1.1 \
  /nix/store/mlybrqa1q1vfzfn2qpp0kaxvfpllpciw-python3.14-netbox-wdm-0.3.0 \
  /nix/store/c2v8pq0nsf4slg9kgv24bl57j34azk59-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/k3z99sm2gyzph9cvshsq44qlj3fcjy0q-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/vx2jlqlibhwmiis0lmf3qp88a87nq7zy-python3.14-netbox-attachments-12.0.0 \
  /nix/store/h0kqakpii03xnhwvkw706wzwq0307wy6-python3.14-netbox-routing-0.5.1 \
  /nix/store/7wmvd8cyjz50i91v3mzrwxp014gy95md-python3.14-pyinstrument-5.1.4-dist \
  /nix/store/jg5zziz18r2q6nqczildr8d3ln7ghj27-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/iyvbs3369v5hxph9lxfm8mhfdxb578i4-python3.14-netbox-contract-2.6.1-dist \
  /nix/store/76fy64shjhyacpa5jwpb6kvj9k994qw0-python3.14-strawberry-graphql-django-0.86.5-dist \
  /nix/store/daly5w302fz0jg5h6phkcpqk17wd9qca-python3.14-netbox-inventory-2.7.1 \
  /nix/store/gizq3rsxzj93crah4cxz7gha2kwbsysa-python3.14-netbox-security-1.6.9-dist \
  /nix/store/k6lc7a5z56z86zr9jhrzhljvgx4llhg6-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/v7658zzrbvqz70s0s8rqfa74lbpmc85m-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/sq06b05y44r73fllk71l3n608s7rgf4c-netbox-4.7.3 \
  /nix/store/wxjrzj1l3jppxm5mpi0dm6bnzcwh61n5-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/bvzg77bj5p4y0z1lb8c2gchvfp8ph4w6-python3.14-netbox-contract-2.6.1 \
  /nix/store/jqmaiakwcxs81k5l3lxdphvsn11g34g4-python3.13-strawberry-graphql-0.319.0 \
  /nix/store/gkp1ij4cxb4g7ggssnwa2i49b96gr89a-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/pai7ni4znnsds9c4q3qxglxlksvmsw47-python3.14-strawberry-graphql-0.319.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xs9ah9gw2lncnwd9d8s457n4n95m7iih-python3.14-netbox-fms-0.5.1 \
  /nix/store/0zf96z4g569w1i0hzb6w9xzhqrslzw9j-python3.14-netbox-lists-4.0.4 \
  /nix/store/i124gxikyqg08iwcipkximfymmjh5v1q-python3.13-coffea-2026.11.0 \
  /nix/store/4p8jikns6yfh253r0598br944x8j74x6-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/bq8ybcd7slgab6ahhv2w0ba228sjbzhb-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/5hxqzpjf636wmpfl3a3q5zi48nslfk3s-python3.14-netbox-notices-1.4.0 \
  /nix/store/93zr547rdn1d7asbzhmfdh6r4i5kv4ms-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/28rgwai9jk6vglz2lsxbx4ivg07l7ldp-python3.14-netbox-bgp-0.20.2 \
  /nix/store/8pr9ys208xni9ss81jh2pixj40viq58h-python3.14-netbox-routing-0.5.1 \
  /nix/store/98rkykzp6yxmk1jmdw4613im2iqisvp4-python3.13-strawberry-graphql-0.319.0 \
  /nix/store/bbi39rbir7kaggb2ihx7vmg4jal77awl-python3.14-netbox-documents-0.8.7 \
  /nix/store/d9azrszj2c7wlljn18yp0gwi5wfxkr4q-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/6z7wzgln8ccsg8sh5nsf12fb355a5qin-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/7w7q3whqhlyl3dl1ni9nfi8ass2ayj05-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/0a5cgd3dc8nv2hzd2knjcnh422vlav1r-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/0mrgw1r905a1ms8910fkr4igzbk040sj-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/6xh47r8m78pqksqaam9053wyqz2kpav9-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/q0lbfaxmdlxwnwb01g9p4p7fqy5ibqgm-python3.14-netbox-inventory-2.7.1 \
  /nix/store/n3pl6kh3gf7b5n91nhjjpxwjqvr45ahx-python3.13-coffea-2026.11.0-dist \
  /nix/store/84ih28j9cimfw6h29238n8k4w38rrywf-netbox-4.7.3 \
  /nix/store/qjv6ir5fc069zfx7jl6gvzkxi9kdhrfx-python3.14-strawberry-graphql-0.319.0 \
  /nix/store/dm6p6d5k77mb4dy5hf3j32nqnnsi123i-python3.14-netbox-security-1.6.9 \
  /nix/store/x55vjhhkqyidprajj3ky82x0sph362rw-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/zlx83dgisc6hv643w4xxyw8m1iq9fwj9-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/xpryx8ydy87w7xlc9ara1qsib6g7xqhw-python3.14-netbox-topology-views-5.0.3-dist \
  /nix/store/qnl2hg660gg1w8yysa2dn6dzmdgy9wcq-python3.14-netbox-facts-0.1.1 \
  /nix/store/2vz9kdxiqmag45h5hx9f282hrsjrqhzz-python3.14-netbox-security-1.6.9-dist \
  /nix/store/1lnqcvzjnm0m8ywd41jmxg26iyvxsrcg-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/b3mwq4pvcf2l65vqb93ilcg2w2nxcwbx-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/nb921bhizsmjdjp6frqs1cff699hr4jq-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/kra5k7qg02lnl5damh3kjyg1x1ypqa5a-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/5jin06hynkxllslryfhlvic03mhc09cb-python3.14-coffea-2026.11.0 \
  /nix/store/8h66pf8k3imxr1yl0fwhavsv1qxljg8a-python3.13-strawberry-graphql-django-0.86.5-dist \
  /nix/store/fyvgkbfdia8q9nkh3k058szx0psqm33m-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/gp5rzp89rwj9dzp6va9b6804z5ka1axc-python3.13-strawberry-graphql-django-0.86.5 \
  /nix/store/wy7f7srzavmh10vinqj2is5rbskzbc3z-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/9vszcsydf3kslis1rlcqyy72zb01j6bn-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/zzcp439lrdmb1q3x2c58fvxbdlqyv863-python3.14-strawberry-graphql-django-0.86.5 \
  /nix/store/pz5ch3wcqys5315wvng1m1falywx5rl5-python3.14-pyinstrument-5.1.4-dist \
  /nix/store/44260jfc6ibfqvv2qx12gh7cq7gz63qz-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/1csri1zq03q6b1sv6ygzak05qxnncpp1-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/pyqm1xvjshvyfjqzlpx89jb2d9naviw4-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/nqf1l6pkn96rybsi8sn9fc7b8ka0ig5q-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/jw4jvagv7vcf5fxq65wxvhradps0fx89-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/01b2zkkisz7n8cipm9fn7l6v4dmwgbm7-python3.14-netbox-sqids-0.3.0 \
  /nix/store/i876l44pv7wyk2wahx3k1bqydf70x4s6-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/3qazyvylk9655rb75x2k2grrrmaa7vxk-python3.13-strawberry-graphql-0.319.0-dist \
  /nix/store/59rh5sshh3vrbv7nd87v9myngqn3414r-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/i1s3zwg862hibhms0crhz5vg105xxw52-python3.14-netbox-documents-0.8.7-dist \
  /nix/store/cfrzrvn9z5a1mv8xrqy64z4q8g3smv67-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/dlmr0wsslhwnaa549mv29gwzzf2f2y6k-python3.13-pyinstrument-5.1.4-dist \
  /nix/store/m8f8ndqnz6gx8lj3ab7hdh1485ly4lka-python3.14-netbox-wdm-0.3.0 \
  /nix/store/i9kj2g5xjcnaxd2m625ykkf9a3kn1kn2-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/m29v5vq721rf8nqm8ig4vpnjhbp59idx-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/nmql54qjc807ijncxpchxdghzb3afx70-python3.14-pyinstrument-5.1.4 \
  /nix/store/aamw06d75xcn3cbvhnzs596zsbn9wjp4-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/ncp4gmx7ar8bhfk4cnqjz5yn91mx016q-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/ni7l79pac6cdz5l0yirhkh7idgvhpfb1-python3.14-netbox-secrets-3.2.0-dist \
  /nix/store/yqcld20ry8a2swx5p43m2nwwryqcbkhc-python3.14-netbox-secrets-3.2.0 \
  /nix/store/jl53pni4ni5gyqrnjp58dq0dn0bxm2yb-python3.14-netbox-contract-2.6.1-dist \
  /nix/store/lqydyv3zyrq7s9yarswjcgsfimp324j7-python3.14-strawberry-graphql-django-0.86.5-dist \
  /nix/store/6bwb33kiv18k7dcggr50h0m6kykq6zxj-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/ri9qb2xr458fyrjql4alkhhqif00yqin-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/xs1g43c7v47ld8ynllk094w7c5c9hmwn-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/df63kw1hvyqi5p3mz8kvsvrn8wr0xqx1-python3.13-pyinstrument-5.1.4 \
  /nix/store/rpq7lc6k2km7ccwg4jmv2h84yjgy9q4x-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/cijlj3931g9zlw6pjzc4qh63f1zngv67-python3.14-coffea-2026.11.0-dist \
  /nix/store/qv37j7dmpzqgdfwfrcdl962nh94yw7jf-python3.14-netbox-attachments-12.0.0 \
  /nix/store/my0a1h5kn5has5i6fb0p0nwpmy893ry5-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/ynfqaabzblbys0f83vgbpyniplsnyqm2-python3.14-strawberry-graphql-0.319.0-dist \
  /nix/store/gn0hdwhvkfk5gkpmwcfrv9c425pspskp-python3.14-netbox-contract-2.6.1 \
  /nix/store/pqcrm33avqsxlmagwnmpy1cldmp5lsd1-python3.14-netbox-topology-views-5.0.3 \
  /nix/store/50ijl7q6j6zd70b2xm9qfgn75bzflrsd-python3.14-netbox-fms-0.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/whqyqil55g7x6932sfbdpli17avqs1f6-python3.13-coffea-2026.11.0 \
  /nix/store/a8anq63h4hxkvqw7kdbflhsg7wgnpw7s-python3.13-pyinstrument-5.1.4 \
  /nix/store/2cxvhw9x51v3pxd1xvrpzyn8dmnpy21p-python3.13-pyinstrument-5.1.4-dist \
  /nix/store/85dlyzx02jw2s6k7xgvbb72hzdi3g8l3-python3.13-strawberry-graphql-0.319.0-dist \
  /nix/store/816dhd4zym6j27id7h1g78f8adgyrjs1-python3.14-coffea-2026.11.0 \
  /nix/store/v2cxp67dzxhkl6rxjym6ys6pxpfbi894-python3.14-pyinstrument-5.1.4-dist \
  /nix/store/nmfnnrniw8skl86wvf2pa5i23vz7c437-python3.13-strawberry-graphql-django-0.86.5 \
  /nix/store/ypwy08bfqryh3ngiaahcvgxq0sgdh32n-python3.14-strawberry-graphql-0.319.0-dist \
  /nix/store/nbkvsaz958skrsmjj38wjdpksgjxmlm3-python3.14-strawberry-graphql-django-0.86.5-dist \
  /nix/store/6incd7jd6r9g60jvvdd2zinv2nhyp5a7-python3.13-coffea-2026.11.0-dist \
  /nix/store/5jk1knf9h83qqbi9i4akdvxsijm5ny51-glances-4.5.9 \
  /nix/store/n0xcmr6ig4dry6xz5lb3qd1bmc986lcl-python3.14-strawberry-graphql-0.319.0 \
  /nix/store/jrq8xy1yk5sqgjs33fwy6hdp8dpyyj8d-python3.14-pyinstrument-5.1.4 \
  /nix/store/3jp6vpfxcwpn0sckm4195gvnvizfry9v-python3.14-strawberry-graphql-django-0.86.5 \
  /nix/store/lsi3pqi7ls7rgcb1a1pyblj4y5sj5k87-python3.13-strawberry-graphql-django-0.86.5-dist \
  /nix/store/j8ghnqpgb4mcakb7icyfjjpvkvqgvqhf-glances-4.5.9-dist \
  /nix/store/zlmrg7x606fhcfym5lnj8pzwpy27180g-python3.14-coffea-2026.11.0-dist \
  /nix/store/ynrs3imwii4i20rsh5fpd9fcp97wf0z6-python3.13-strawberry-graphql-0.319.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 37 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-sqids
- python313Packages.pyinstrument
- netboxPlugins.netbox-documents
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.pyinstrument
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django
- python314Packages.coffea
- python313Packages.coffea

---
### `aarch64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 37 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-rir-manager
- python313Packages.pyinstrument
- netboxPlugins.netbox-documents
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.pyinstrument
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django
- python313Packages.coffea
- python314Packages.coffea

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- glances
- python313Packages.coffea
- python313Packages.pyinstrument
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.coffea
- python314Packages.pyinstrument
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django

From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] corosync, git-annex-remote-rclone and 3 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 11:51:09 +0000
Message-ID: <601510.c7671673385@nixpkgs.nixlore.dev>
In-Reply-To: <601510@nixpkgs.nixlore.dev>
References: <601510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601510#issuecomment-7671673385
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601510`
Commit: [`e62b548f23e5e59dccd2dfcdc6053f917cf1a721`](https://github.com/NixOS/nixpkgs/commit/e62b548f23e5e59dccd2dfcdc6053f917cf1a721) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e62b548f23e5e59dccd2dfcdc6053f917cf1a721..pull/601510/head))
Merge: [`c5b0bdbd11cf966bec00235aeb7fd52bf1c2b694`](https://github.com/NixOS/nixpkgs/commit/c5b0bdbd11cf966bec00235aeb7fd52bf1c2b694)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49023093326/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hdfcps95r23yhpdpjccxzs118mk6w1vc-field-monitor-51.0 \
  /nix/store/sh7sd5gfyw7qpcgb3716yg1bw2aj7ys6-xen-4.22.0-boot \
  /nix/store/wkvadlgwzb8q2vsrcnkynfrdagnywczi-git-remote-gcrypt-1.5-man \
  /nix/store/dq7n0jmkm0vkfab5xlmgb9fhzndmfl48-podman-bootc-0.1.2 \
  /nix/store/rz9w9pkh7ymirn8p2iv5rh9l0cn1z195-xen-4.22.0-boot \
  /nix/store/bgj5vdfvqk4p7wxfppbaz8xfifdmbvwn-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/2zhf3yhf2xpvrfd1k3z6sb64hpacpj4i-libvirt-dbus-1.4.1 \
  /nix/store/2h2q1yfs6v9jcldn427i77hhksqq6i52-corosync-qdevice-3.0.4 \
  /nix/store/1q881xrkw0azv1rlirkj71ca2xlcqqjf-libvirt-dbus-1.4.1-man \
  /nix/store/a46adljd23fzf9z5jlm0wazmiwyfyiq2-libvmi-0.14.0-unstable-2026-01-04 \
  /nix/store/9cmf2sjqykks0fanmkhrihcqjjn72z3s-virt-manager-5.1.0 \
  /nix/store/gwfa50ki8dd6nc1ypnwp5sw9i447k0q0-ssl-cert-check-4.14 \
  /nix/store/y2rha4cclhkdl4a1wppm61b85y310lpn-libvmi-0.14.0-unstable-2026-01-04-lib \
  /nix/store/0k1rsgk6wpkb9136i3mk93hr3vzkkzgr-ocf-resource-agents \
  /nix/store/ifdfb1c6c00q4jfgdi6svi3nzlmdc36y-qemu-xen-11.1.2-ga \
  /nix/store/gh1f8iviffabx54xli7q8amld2x3lf57-libguestfs-1.56.2 \
  /nix/store/y85ghvblms0bg4khkg57nwdcv26xz2jd-vagrant-2.4.9 \
  /nix/store/rwcq90mh3m66qh92qyl54ylm7p1mdigl-drbd-9.34.0 \
  /nix/store/xdp01gxmgj407d0ny2kalsyhvms90zs7-libvirt-glib-5.0.0-dev \
  /nix/store/7wpr61h6h49hgxinw7rczfx1w3ivqq88-xen-4.22.0 \
  /nix/store/psz7156xxyh7fxvyagv3cp6d3rkl2bz1-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/d6r913wicdb2x75cmyri29z96b9y1dh4-libvirt-12.8.0 \
  /nix/store/a1ad9lijs2y53drak3pisi9d6rkddz0p-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/azdgr1ivgglqd2jf17p0c2h5p6bhnb45-virt-v2v-2.8.1 \
  /nix/store/hd207sls6yfbhlp8m4zlc9dq21fr7l2y-libguestfs-1.56.2-guestfsd \
  /nix/store/6wb7k0di9g50wnw2x186kljadl1jp54x-xen-4.22.0-doc \
  /nix/store/xy0n2wh4s0lzldb99akd1j3djqfd58lg-corosync-3.1.9 \
  /nix/store/nwvbzxw14x48rxn2cnq1i01qqggl838l-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/q14n5i8cw33ib94vzxkhq74d4gwjlxdp-libguestfs-1.56.2 \
  /nix/store/cxh02gq34m195k39gzqgv635bzwxapm7-xen-4.22.0-doc \
  /nix/store/3sk36d68q8l1r58lzncd1qm1js4hb9dd-appvm-0.6 \
  /nix/store/sgbch6kp200s0dli6jziv4bm97b9pfp5-libguestfs-1.56.2-guestfsd \
  /nix/store/5skxihxyqbcqvig8f20h4v5ybjnqdg8m-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/3v6x8l9vzd9x6kn4kpzwc3vwfvi6n66j-diffoscope-341-dist \
  /nix/store/6nvyavs0r69jzz4rg7hpck9iag2bw3q9-libvmi-0.14.0-unstable-2026-01-04-dev \
  /nix/store/gj5h013abbn18mdldwbalhqd6m6nlwhv-virtnbdbackup-2.53 \
  /nix/store/y0knbpb6nalmzvavq71h73rlnmrddqmh-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/327sp3mq3ciy87ywy1zv82wsnlpfivch-git-remote-gcrypt-1.5 \
  /nix/store/6y8jr130nyvlbmj8v37lbvfiwp6vhswj-libvirt-glib-5.0.0 \
  /nix/store/xwlcggz2cc36031b2pkhrf420ijlvigl-xen-4.22.0-dev \
  /nix/store/fzf6m1cxk08b39yz9kjzr7f17ifm7icl-minikube-1.39.0 \
  /nix/store/9zyba2i938dmh21il9hjv5iwyiqflilf-collectd-5.12.0 \
  /nix/store/rslmx4vsdiwpgm1rbvy0vm0a5a7acgnb-gnome-boxes-50.0 \
  /nix/store/7y6qgihs5cqdnyjzmdgldqlbilbmgxx9-virt-top-1.1.2 \
  /nix/store/l89k0i64cgrp3hpbf5s1ry5616j1hlf8-ocaml5.5.2-oxenstored-26.1.0-doc \
  /nix/store/cr4mdba3k2ci4jkdvdmpjf4vhi5xhd09-mgmt-1.1.0 \
  /nix/store/lx9yg6s553rlw8ag2lm4w0103msvb5ak-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/1bn8dl0jk46xjasllvhqamlj04y2gn7w-git-annex-remote-rclone-0.8 \
  /nix/store/r58f7jhqbln1zjvn5ndwxaf95ws8l07f-libvirt-glib-5.0.0-devdoc \
  /nix/store/c3nzb8s7fl0cbd029fspvaix80847j6b-xen-4.22.0 \
  /nix/store/6dda30lgl70qwa6l29mzk2s2r3lz8vqm-xen-4.22.0-man \
  /nix/store/9xyc3ibb09xahfw9aprh3976pbh7rjnv-ocaml5.5.2-oxenstored-26.1.0 \
  /nix/store/iz8xprg8yqvnnc9bj9s6af0lcaxmsqd4-xen-4.22.0-dev \
  /nix/store/q4mkspfympzg5jpmz0f48q9ilisww5dl-virt-viewer-11.0 \
  /nix/store/0sgyxizlacb8hrsvhbglmjv8vlj7zyzi-python3.13-libvirt-python-12.8.0 \
  /nix/store/bk3cndcksbz08av4jjd970kg26ai281j-librenms-26.10.2 \
  /nix/store/smrf548zh3dcqp0p2yy86snrpximvanm-qemu-xen-11.1.2-debug \
  /nix/store/rhccgcn3a632qvq2gpa38rjjbnvn4j07-xen-4.22.0-ocaml \
  /nix/store/j8aysflfbzd22slvgwxal7lj9z6iwc7y-diffoscope-341 \
  /nix/store/g4bfq8cnan2vyrpia0cik95yjbl7f0qy-python3.14-libvirt-python-12.8.0 \
  /nix/store/xp22wgs4il8y2q5psqxswlqyvadzcfc3-remmina-1.4.44 \
  /nix/store/0ahyvffjhf4r86f28hbysqid7sf6yqmm-qemu-xen-11.1.2-doc \
  /nix/store/s286006idzg9z5gzk7lslzz9gph228bs-xen-guest-agent-0.4.0-unstable-2024-05-31 \
  /nix/store/347xjkkf19vk4v4nf2p3l4bzi9qvn06m-diffoscope-341-man \
  /nix/store/sv5wpbkzyyz7fp3csancybj3cpg3ynqc-pacemaker-3.0.1 \
  /nix/store/y62s2ryyns10qzm3nmdhhpj5k1ldm46m-xen-4.22.0-ocaml \
  /nix/store/07b0l9rndgivii21w3j6vyrc190v9c14-ocaml-libvirt-0.6.1.5 \
  /nix/store/2vfmapl4g36fbj4m1wk7a084six264hq-kraft-0.12.16 \
  /nix/store/s1bj4ir6hb4sxdnzgpih06alnnf3wgiq-xen-4.22.0-man \
  /nix/store/nphgsal9rxwn1qlakwkyyzrpw5nz71y4-qemu-xen-11.1.2 \
  /nix/store/3zj0gqy9m1y55p9gzpxn4q8n00zpf63q-pacemaker-3.0.1-man \
  /nix/store/n62nwgfi7a137lkg1z8sjrk9q1gvbpbl-virtnbdbackup-2.53-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nbdgajzfc8csqray994938fs6hq8g7rl-git-remote-gcrypt-1.5 \
  /nix/store/07yg9a5ax3l09sgiiinp77jnpaf2wqns-drbd-9.34.0 \
  /nix/store/apmgajlma9d7vm4rfbvk5g5d9acllwi7-corosync-3.1.9 \
  /nix/store/k7wf73d5ilki391fsqdy0rwvggv9arwy-ssl-cert-check-4.14 \
  /nix/store/9dcc5zp8jsdpycplijasvnnmp7ycz3b5-pacemaker-3.0.1-man \
  /nix/store/jn65zi4pn2mzn3p9nzh35clv531p0a2m-git-annex-remote-rclone-0.8 \
  /nix/store/gyw58r23nq0ff6l3kvr0ychgzqqwh1l9-ocf-resource-agents \
  /nix/store/frw12003f72caz3y8q41z43c62wj8gg7-git-remote-gcrypt-1.5-man \
  /nix/store/pw33c9jagday48n291qysrb48a1a98c4-remmina-1.4.44 \
  /nix/store/yj1k69i1n2x7jy455ic45yq8xa29djlr-pacemaker-3.0.1 \
  /nix/store/jcxy75l2az9s29r686r0zcl0fkmrv8kz-corosync-qdevice-3.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lqc0phsg33236c6g0bw4spkyk1y0ka9-remmina-1.4.44 \
  /nix/store/36ajxp3h9yv03iqa7i3wnvf1zk9y6zzc-git-remote-gcrypt-1.5-man \
  /nix/store/q81pzyiq9rq3214pyqjkr446dgpxj8qh-git-annex-remote-rclone-0.8 \
  /nix/store/zx7rvwzfjjm8nxgaykvyjg00pbla9sz9-git-remote-gcrypt-1.5
```
---
### `x86_64-linux`

  :white_check_mark: 43 packages built:

- corosync
- corosync-qdevice
- appvm
- drbd
- collectd
- git-annex-remote-rclone
- git-remote-gcrypt
- gnome-boxes
- kraft
- libguestfs (python314Packages.guestfs)
- field-monitor
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- librenms
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- ocf-resource-agents
- pacemaker
- perlPackages.SysVirt (perl5Packages.SysVirt)
- prometheus-libvirt-exporter
- python313Packages.guestfs
- podman-bootc
- python313Packages.libvirt-python
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- remmina
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- ssl-cert-check
- python313Packages.xen
- virt-manager
- virt-top
- vagrant
- virt-viewer
- virt-v2v
- xen-guest-agent
- virtnbdbackup
- diffoscope

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- corosync
- corosync-qdevice
- git-annex-remote-rclone
- git-remote-gcrypt
- ocf-resource-agents
- pacemaker
- ssl-cert-check
- drbd
- remmina

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- git-annex-remote-rclone
- git-remote-gcrypt
- remmina

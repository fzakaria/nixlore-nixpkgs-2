From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 2.1.1 -> 2.2.0
Date: Sat, 15 Jul 2023 22:52:45 +0000
Message-ID: <243630.c1636907150@nixpkgs.nixlore.dev>
In-Reply-To: <243630@nixpkgs.nixlore.dev>
References: <243630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243630#issuecomment-1636907150
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243630` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python310Packages.bytewax
- python310Packages.bytewax.dist
- python310Packages.confluent-kafka
- python310Packages.confluent-kafka.dist
- python310Packages.streamz
- python310Packages.streamz.dist
- python311Packages.confluent-kafka
- python311Packages.confluent-kafka.dist
- python311Packages.streamz
- python311Packages.streamz.dist

  33 packages built:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- collectd
- haskellPackages.haskakafka
- haskellPackages.haskakafka.doc
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-client.doc
- haskellPackages.hw-kafka-conduit
- haskellPackages.hw-kafka-conduit.doc
- haskellPackages.pipes-kafka
- haskellPackages.pipes-kafka.doc
- kafka-delta-ingest
- kcat
- libserdes
- libserdes.dev
- ntopng
- php81Extensions.rdkafka
- php82Extensions.rdkafka
- php83Extensions.rdkafka
- qemu_full
- qemu_full.debug
- qemu_full.ga
- rdkafka
- rsyslog
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- vector

Result of `nixpkgs-review pr 243630` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- collectd
- kafka-delta-ingest
- ntopng
- python310Packages.bytewax
- python310Packages.bytewax.dist
- python310Packages.streamz
- python310Packages.streamz.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- qemu_full

  17 packages built:

- haskellPackages.haskakafka
- haskellPackages.haskakafka.doc
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-client.doc
- haskellPackages.hw-kafka-conduit
- haskellPackages.hw-kafka-conduit.doc
- haskellPackages.pipes-kafka
- haskellPackages.pipes-kafka.doc
- kcat
- libserdes
- libserdes.dev
- python310Packages.confluent-kafka
- python310Packages.confluent-kafka.dist
- python311Packages.confluent-kafka
- python311Packages.confluent-kafka.dist
- rdkafka
- vector

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: Add zstd support
Date: Thu, 08 Jul 2021 11:43:44 +0000
Message-ID: <129520.c876369733@nixpkgs.nixlore.dev>
In-Reply-To: <129520@nixpkgs.nixlore.dev>
References: <129520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129520#issuecomment-876369733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 129520` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- bareos

  1 package failed to build and already failed to build on hydra master:

- python38Packages.streamz: log was empty

  1 package failed to build and are new build failure:

- ceph-client: log was empty

23 packages built:

- ceph (ceph-dev)
- ceph-csi
- clickhouse
- collectd
- collectd-data
- haskellPackages.haskakafka
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-conduit
- haskellPackages.mu-kafka
- haskellPackages.pipes-kafka
- kafkacat
- libceph
- libserdes
- php74Extensions.rdkafka
- php80Extensions.rdkafka
- python38Packages.confluent-kafka
- python39Packages.confluent-kafka
- python39Packages.streamz
- qemu_full
- rdkafka
- rsyslog
- sambaFull (samba4Full)
- vector

---
builder timed out for ceph-client

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 1.4.4 -> 1.5.2
Date: Wed, 25 Nov 2020 11:12:17 +0000
Message-ID: <102566.c733641706@nixpkgs.nixlore.dev>
In-Reply-To: <102566@nixpkgs.nixlore.dev>
References: <102566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102566#issuecomment-733641706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102566` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- bareos
- collectd
- collectd-data
- python27Packages.confluent-kafka

  3 packages failed to build:

- python37Packages.streamz
- python38Packages.streamz
- vector

  8 packages built:

- haskellPackages.haskakafka
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-conduit
- haskellPackages.pipes-kafka
- kafkacat
- python37Packages.confluent-kafka
- python38Packages.confluent-kafka
- rdkafka

All failures are test failures which failed because of the darwin sandbox.

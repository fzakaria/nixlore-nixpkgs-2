From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: python2 -> python3
Date: Tue, 16 Mar 2021 19:25:13 +0000
Message-ID: <116542.r613642752@nixpkgs.nixlore.dev>
In-Reply-To: <116542@nixpkgs.nixlore.dev>
References: <116542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116542#pullrequestreview-613642752
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

------------

Result of `nixpkgs-review pr 116542` at 7c7c004a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- bareos
- samba4Full
- sambaFull

  1 package failed to build because of an internal bot OOM condition:

- vector <https://gist.github.com/f948775972b13a2d2ad8ba2b2da1d755>

  5 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- clickhouse
- libceph
- qemu_full

  16 packages built successfully:

- collectd <https://gist.github.com/b01604b6f1a997c0014d426d1b5928aa>
- collectd-data <https://gist.github.com/3e06fa873ed3925cba86274018de0510>
- haskellPackages.haskakafka <https://gist.github.com/71217a44eea9e0e23b87a8a70db12a29>
- haskellPackages.hw-kafka-client <https://gist.github.com/c49401428c34343cf180600c6bf774d4>
- haskellPackages.hw-kafka-conduit <https://gist.github.com/2c67bb98f40099b630bb05418571ffbd>
- haskellPackages.pipes-kafka <https://gist.github.com/813e67cee8ed6be41312f263307f82dd>
- kafkacat <https://gist.github.com/1962c9dbf10d62b1c587f7fb32f8ec77>
- php73Extensions.rdkafka <https://gist.github.com/d3258248e12b56255d654cfc5640a8ad>
- php74Extensions.rdkafka <https://gist.github.com/fd53d7be128e8fee006cf5bb437b1529>
- php80Extensions.rdkafka <https://gist.github.com/da4f9a770f411768702526af24b3b331>
- python38Packages.confluent-kafka <https://gist.github.com/c89e92aafa34122ff703c3943b80a017>
- python38Packages.streamz <https://gist.github.com/be7a103dcb563232bd33ff250b813bfe>
- python39Packages.confluent-kafka <https://gist.github.com/5e28334dc3413635b17364378cf92efe>
- python39Packages.streamz <https://gist.github.com/79acfcd79dc4a4bb6cf8671f2eabe667>
- rdkafka <https://gist.github.com/05c77b616b010882df080905135b262f>
- rsyslog <https://gist.github.com/fa2d8eeadb29ad12967ce5b48d87535d>

-----------

Result of `nixpkgs-review pr 116542` at 7c7c004a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- bareos
- clickhouse
- python38Packages.streamz
- python39Packages.streamz

  1 package failed to build because of an internal bot OOM condition:

- vector <https://gist.github.com/165e3f8fbc57ad78adc3ff0ff7b074f9>

  4 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full

  11 packages built successfully:

- collectd <https://gist.github.com/621b8d96cee7c15bf56a0f70ad8882cd>
- collectd-data <https://gist.github.com/9ce0a1f3a0c9c3ed65944e3ced90fe08>
- haskellPackages.haskakafka <https://gist.github.com/86b0b2a8cd8ab58d44ba96141a5abda1>
- haskellPackages.hw-kafka-client <https://gist.github.com/18705d7dadfe5bd7ed69065ed1002579>
- haskellPackages.hw-kafka-conduit <https://gist.github.com/03946ad8adc8dddd6b96d6319203e746>
- haskellPackages.pipes-kafka <https://gist.github.com/b641ac332a667d3fee635a25c9ef17bd>
- kafkacat <https://gist.github.com/8c896a32375784c5f268c73f5756328b>
- python38Packages.confluent-kafka <https://gist.github.com/63d93c27da23b878e652551fd4b677a6>
- python39Packages.confluent-kafka <https://gist.github.com/ec145562a0fdd93c20fcf4f1e0f139a8>
- rdkafka <https://gist.github.com/c3a296cb05a6a347b77d42012fa2029c>
- rsyslog <https://gist.github.com/305facc57eefc7ba1215c3f0d917c306>

Reviewed-by: rmcgibbo <rmcgibbo@users.noreply.github.com>

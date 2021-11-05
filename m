From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: fix on darwin
Date: Fri, 05 Nov 2021 09:49:10 +0000
Message-ID: <144653.c961757629@nixpkgs.nixlore.dev>
In-Reply-To: <144653@nixpkgs.nixlore.dev>
References: <144653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144653#issuecomment-961757629
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `sandbox = false`

Result of `nixpkgs-review pr 144653` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- openstackclient (python39Packages.python-openstackclient)
- python38Packages.oslo-concurrency
- python38Packages.oslo-log
- python38Packages.python-manilaclient
- python38Packages.subunit2sql
- python38Packages.swift
- python38Packages.tempest
- python39Packages.osc-lib
- python39Packages.oslo-concurrency
- python39Packages.oslo-log
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-manilaclient
- python39Packages.subunit2sql
- python39Packages.swift
- python39Packages.tempest

  25 packages built:

- libredirect
- python38Packages.keystoneauth1
- python38Packages.openstacksdk
- python38Packages.osc-lib
- python38Packages.oslo-db
- python38Packages.oslo-serialization
- python38Packages.oslo-utils
- python38Packages.python-cinderclient
- python38Packages.python-glanceclient
- python38Packages.python-heatclient
- python38Packages.python-ironicclient
- python38Packages.python-keystoneclient
- python38Packages.python-novaclient
- python38Packages.python-openstackclient
- python38Packages.python-swiftclient
- python39Packages.keystoneauth1
- python39Packages.openstacksdk
- python39Packages.oslo-db
- python39Packages.oslo-serialization
- python39Packages.oslo-utils
- python39Packages.python-cinderclient
- python39Packages.python-glanceclient
- python39Packages.python-keystoneclient
- python39Packages.python-novaclient
- swiftclient (python39Packages.python-swiftclient)

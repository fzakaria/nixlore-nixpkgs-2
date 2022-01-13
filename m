From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eventlet: switch to pytestCheckHook
Date: Thu, 13 Jan 2022 16:59:48 +0000
Message-ID: <154897.c1012326892@nixpkgs.nixlore.dev>
In-Reply-To: <154897@nixpkgs.nixlore.dev>
References: <154897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154897#issuecomment-1012326892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 154897` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python310Packages.zake
- python39Packages.zake

  10 packages failed to build and already failed to build on hydra master:

- home-assistant: log was empty
- python310Packages.osc-lib: log was empty
- python310Packages.oslo-db: log was empty
- python310Packages.python-heatclient: log was empty
- python310Packages.python-ironicclient: log was empty
- python310Packages.python-manilaclient: log was empty
- python310Packages.python-openstackclient: log was empty
- python310Packages.subunit2sql: log was empty
- python310Packages.swift: log was empty
- python310Packages.tempest: log was empty

52 packages built:

- appdaemon
- gdbgui
- onionshare
- onionshare-gui
- openstackclient (python39Packages.python-openstackclient)
- python310Packages.aioambient
- python310Packages.cassandra-driver
- python310Packages.eventlet
- python310Packages.flask-socketio
- python310Packages.kazoo
- python310Packages.keystoneauth1
- python310Packages.openstacksdk
- python310Packages.oslo-concurrency
- python310Packages.oslo-log
- python310Packages.oslo-serialization
- python310Packages.oslo-utils
- python310Packages.python-cinderclient
- python310Packages.python-engineio
- python310Packages.python-glanceclient
- python310Packages.python-keystoneclient
- python310Packages.python-novaclient
- python310Packages.python-socketio
- python310Packages.python-swiftclient
- python310Packages.tago
- python39Packages.aioambient
- python39Packages.cassandra-driver
- python39Packages.eventlet
- python39Packages.flask-socketio
- python39Packages.kazoo
- python39Packages.keystoneauth1
- python39Packages.openstacksdk
- python39Packages.osc-lib
- python39Packages.oslo-concurrency
- python39Packages.oslo-db
- python39Packages.oslo-log
- python39Packages.oslo-serialization
- python39Packages.oslo-utils
- python39Packages.python-cinderclient
- python39Packages.python-engineio
- python39Packages.python-glanceclient
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-keystoneclient
- python39Packages.python-manilaclient
- python39Packages.python-novaclient
- python39Packages.python-socketio
- swiftclient (python39Packages.python-swiftclient)
- python39Packages.subunit2sql
- python39Packages.swift
- python39Packages.tago
- python39Packages.tempest
- zk-shell

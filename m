From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.oslo-serialization: 4.2.0 -> 4.3.0
Date: Fri, 18 Feb 2022 23:36:42 +0000
Message-ID: <160789.c1045352646@nixpkgs.nixlore.dev>
In-Reply-To: <160789@nixpkgs.nixlore.dev>
References: <160789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160789#issuecomment-1045352646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 160789` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build and already failed to build on hydra master:

- python310Packages.oslo-log: log was empty
- python310Packages.oslo-serialization: log was empty
- python310Packages.python-cinderclient: log was empty
- python310Packages.python-heatclient: log was empty
- python310Packages.python-keystoneclient: log was empty
- python310Packages.python-manilaclient: log was empty
- python310Packages.python-novaclient: log was empty
- python310Packages.python-openstackclient: log was empty
- python310Packages.python-swiftclient: log was empty
- python310Packages.tempest: log was empty

10 packages built:

- openstackclient (python39Packages.python-openstackclient)
- python39Packages.oslo-log
- python39Packages.oslo-serialization
- python39Packages.python-cinderclient
- python39Packages.python-heatclient
- python39Packages.python-keystoneclient
- python39Packages.python-manilaclient
- python39Packages.python-novaclient
- swiftclient (python39Packages.python-swiftclient)
- python39Packages.tempest

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hacking: disable only failing tests
Date: Sun, 27 Mar 2022 12:11:20 +0000
Message-ID: <165437.c1079917625@nixpkgs.nixlore.dev>
In-Reply-To: <165437@nixpkgs.nixlore.dev>
References: <165437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165437#issuecomment-1079917625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165437` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- python310Packages.osc-lib: plain log <https://termbin.com/229s>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/c785cc6dff19e13645fb4dffb1bfe41b/raw/index.html>
- python310Packages.python-heatclient: log was empty
- python310Packages.python-ironicclient: log was empty
- python310Packages.python-manilaclient: log was empty
- python310Packages.python-openstackclient: log was empty

23 packages built:

- openstackclient (python39Packages.python-openstackclient)
- python310Packages.hacking
- python310Packages.keystoneauth1
- python310Packages.openstacksdk
- python310Packages.python-cinderclient
- python310Packages.python-glanceclient
- python310Packages.python-keystoneclient
- python310Packages.python-novaclient
- python310Packages.python-swiftclient
- python310Packages.tempest
- python39Packages.hacking
- python39Packages.keystoneauth1
- python39Packages.openstacksdk
- python39Packages.osc-lib
- python39Packages.python-cinderclient
- python39Packages.python-glanceclient
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-keystoneclient
- python39Packages.python-manilaclient
- python39Packages.python-novaclient
- swiftclient (python39Packages.python-swiftclient)
- python39Packages.tempest

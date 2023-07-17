From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.maxminddb: fix build on Darwin
Date: Mon, 17 Jul 2023 23:01:23 +0000
Message-ID: <244063.c1639003155@nixpkgs.nixlore.dev>
In-Reply-To: <244063@nixpkgs.nixlore.dev>
References: <244063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244063#issuecomment-1639003155
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 244063` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
- python311Packages.sopel
- python311Packages.sopel.dist

  51 packages built:

- ansible (python310Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (python310Packages.ansible-core.dist)
- ansible_2_13
- ansible_2_13.dist
- ansible_2_14
- ansible_2_14.dist
- kargo
- kargo.dist
- parsedmarc (python310Packages.parsedmarc)
- parsedmarc.dist (python310Packages.parsedmarc.dist)
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.ansible.dist
- python310Packages.geoip2
- python310Packages.geoip2.dist
- python310Packages.maxminddb
- python310Packages.maxminddb.dist
- python310Packages.pytest-testinfra
- python310Packages.pytest-testinfra.dist
- python310Packages.sopel
- python310Packages.sopel.dist
- ttp (python310Packages.ttp)
- ttp.dist (python310Packages.ttp.dist)
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-core
- python311Packages.ansible-core.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible.dist
- python311Packages.geoip2
- python311Packages.geoip2.dist
- python311Packages.maxminddb
- python311Packages.maxminddb.dist
- python311Packages.parsedmarc
- python311Packages.parsedmarc.dist
- python311Packages.ttp
- python311Packages.ttp.dist
- zeronet-conservancy

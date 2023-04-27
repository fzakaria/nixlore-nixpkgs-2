From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamllint: 1.29.0 -> 1.31.0
Date: Thu, 27 Apr 2023 10:28:44 +0000
Message-ID: <228311.c1525410357@nixpkgs.nixlore.dev>
In-Reply-To: <228311@nixpkgs.nixlore.dev>
References: <228311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228311#issuecomment-1525410357
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/cfx6k5fxzp2zv96kijjgaf7l4mh2zb3s-python3.10-pytest-ansible-2.2.4.drv'...
building '/nix/store/c59cqajfw86h70glicnh1vag83ay8s7a-python3.11-pytest-ansible-2.2.4.drv'...
error: builder for '/nix/store/c59cqajfw86h70glicnh1vag83ay8s7a-python3.11-pytest-ansible-2.2.4.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'pytest_ansible-2.2.4.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./pytest_ansible-2.2.4-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement ansible<2.10 (from pytest-ansible) (from versions: none)
       > ERROR: No matching distribution found for ansible<2.10
       > 
       For full logs, run 'nix log /nix/store/c59cqajfw86h70glicnh1vag83ay8s7a-python3.11-pytest-ansible-2.2.4.drv'.
error: builder for '/nix/store/cfx6k5fxzp2zv96kijjgaf7l4mh2zb3s-python3.10-pytest-ansible-2.2.4.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'pytest_ansible-2.2.4.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./pytest_ansible-2.2.4-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement ansible<2.10 (from pytest-ansible) (from versions: none)
       > ERROR: No matching distribution found for ansible<2.10
       > 
       For full logs, run 'nix log /nix/store/cfx6k5fxzp2zv96kijjgaf7l4mh2zb3s-python3.10-pytest-ansible-2.2.4.drv'.
error: 2 dependencies of derivation '/nix/store/4p5b9fsnslzl6f1zj24h28wccwicilc5-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jn4j6p761i4w41vzp3ghwr8v4qqzpmpq-review-shell.drv' failed to build
4 packages failed to build:
python310Packages.pytest-ansible python310Packages.pytest-ansible.dist python311Packages.pytest-ansible python311Packages.pytest-ansible.dist

79 packages built:
ansible ansible-later ansible-later.dist ansible-lint ansible-lint.dist ansible.dist ansible_2_12 ansible_2_12.dist ansible_2_13 ansible_2_13.dist chart-testing fdroidserver fdroidserver.dist kargo kargo.dist mozillavpn mozphab mozphab.dist napalm napalm.dist peering-manager python310Packages.ansible python310Packages.ansible-compat python310Packages.ansible-compat.dist python310Packages.ansible-kernel python310Packages.ansible-kernel.dist python310Packages.ansible-runner python310Packages.ansible-runner.dist python310Packages.ansible.dist python310Packages.glean-parser python310Packages.glean-parser.dist python310Packages.glean-sdk python310Packages.glean-sdk.dist python310Packages.junos-eznc python310Packages.junos-eznc.dist python310Packages.napalm python310Packages.napalm-hp-procurve python310Packages.napalm-hp-procurve.dist python310Packages.napalm.dist python310Packages.netmiko python310Packages.netmiko.dist python310Packages.ntc-templates python310Packages.ntc-templates.dist ttp ttp.dist yamllint yamllint.dist python311Packages.ansible python311Packages.ansible-compat python311Packages.ansible-compat.dist python311Packages.ansible-core python311Packages.ansible-core.dist python311Packages.ansible-kernel python311Packages.ansible-kernel.dist python311Packages.ansible-later python311Packages.ansible-later.dist python311Packages.ansible-lint python311Packages.ansible-lint.dist python311Packages.ansible-runner python311Packages.ansible-runner.dist python311Packages.ansible.dist python311Packages.glean-parser python311Packages.glean-parser.dist python311Packages.glean-sdk python311Packages.glean-sdk.dist python311Packages.junos-eznc python311Packages.junos-eznc.dist python311Packages.napalm python311Packages.napalm-hp-procurve python311Packages.napalm-hp-procurve.dist python311Packages.napalm.dist python311Packages.netmiko python311Packages.netmiko.dist python311Packages.ntc-templates python311Packages.ntc-templates.dist python311Packages.ttp python311Packages.ttp.dist python311Packages.yamllint python311Packages.yamllint.dist
```
Fixed in #228427

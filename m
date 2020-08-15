From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zabbix.server-mysql and zabbix.server-pgsql broken on master
Date: Sat, 15 Aug 2020 20:39:06 +0000
Message-ID: <95532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95532
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

`zabbix.server-mysql` and `zabbix.server-pgsql` broke recently: https://hydra.nixos.org/build/122059780. I briefly poked around but I'm not sure what the problem or solution is. If anyone has any insight much appreciated.

@jonringer took a quick look as well and had [this](https://github.com/NixOS/nixpkgs/issues/95475#issuecomment-674441702) comment.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A zabbix.server-mysql` on `master`, see build failure: `configure: error: LIBXML2 library not found`

**Expected behavior**
A clear and concise description of what you expected to happen.

I expected the program to compile.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@PsyanticY

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: zabbix.server-mysql zabbix.server-pgsql
# a list of nixos modules affected by the problem
module: services.zabbixServer
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95532

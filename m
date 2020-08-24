From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb/mysql permission denied
Date: Mon, 24 Aug 2020 11:21:14 +0000
Message-ID: <96166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96166
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The ExecStartPost script is failing on mariadb, because the user seems missing. this could be fixed with `-u root` (I think)

**To Reproduce**
Steps to reproduce the behavior:
1. install mariadb as the mysql service
2. create a user via services.mysql.ensureUsers
3. see it fail

**Expected behavior**
The user should be created

Add any other context about the problem here.

**Notify maintainers**

CC @thoughtpolice

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
nixpkgs = master

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.mysql
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96166

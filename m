From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apache-airflow fails to build with python-slugify >=5.0
Date: Sun, 10 Oct 2021 21:14:19 +0000
Message-ID: <141213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141213
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As of https://github.com/NixOS/nixpkgs/pull/126255, apache-airflow fails to build due to the constraint here:

https://github.com/apache/airflow/blob/2.1.4/setup.cfg#L143

### Notify maintainers
@bhipple @costrouc @ingenieroariel

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: apache-airflow
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141213

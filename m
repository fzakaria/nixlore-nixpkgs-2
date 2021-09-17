From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.flask_migrate fails build/test: Error: No such template 'custom_template'
Date: Fri, 17 Sep 2021 21:43:54 +0000
Message-ID: <138330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138330
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.flask_migrate` fails build as: https://hydra.nixos.org/build/153131050

```
test_migrate_upgrade (tests.test_custom_template.TestMigrate) ... 
$ flask db init -t ./custom_template

Error: No such template 'custom_template'

FAIL
```

### Notify maintainers

None.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.flask_migrate
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138330

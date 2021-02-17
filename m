From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysqltuner: add basic_passwords.txt
Date: Wed, 17 Feb 2021 21:10:42 +0000
Message-ID: <113517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113517
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running mysqltuner, it says:

```
-------- Security Recommendations ------------------------------------------------------------------
...
[!!] There is no basic password file list!
```

So i suggest to add `basic_passwords.txt` to the package that in included in the projects repo.

https://github.com/major/MySQLTuner-perl/blob/master/basic_passwords.txt

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@peterhoeg

**Metadata**
used with `nix run -f channel:nixos-unstable mysqltuner -c mysqltuner`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113517

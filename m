From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.nbval fails build/test:
Date: Fri, 17 Sep 2021 23:15:55 +0000
Message-ID: <138338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138338
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.nbval` fails build as: https://hydra.nixos.org/build/153067249

```
__________________________ test_ignore.ipynb::Cell 1 ___________________________
Notebook cell execution failed
Cell 1: Cell outputs differ

Input:
sys.stdout.write('test\n')

Traceback:
Unexpected output fields from running code: {'text/plain'}
```

### Notify maintainers

@costrouc 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.nbval
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138338

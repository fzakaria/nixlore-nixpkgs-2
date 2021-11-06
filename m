From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTest testScript could be typechecked
Date: Sat, 06 Nov 2021 12:45:30 +0000
Message-ID: <144876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144876
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the enhancement

More programming mistakes in `nixosTest` `testScript` can be caught early.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make a typo in a machine method name near the end of a long test, e.g. `machine.succed`
2. Run the test
3. Wait for the test to complete
4. Discover the silly mistake and reflect on the way you're spending your life

### Expected behavior

We already run mypy but it appears that we don't have enough types or the machine variables aren't typed.

### Notify maintainers

Not sure, maybe @tfc @andir

### Metadata

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - nixosTest
 - nixosTests
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144876

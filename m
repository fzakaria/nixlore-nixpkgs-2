From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP default extensions not documented
Date: Fri, 27 Nov 2020 16:54:55 +0000
Message-ID: <105161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105161
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Our documentation doesn't include a list of extensions included by default. If I want to know what extensions `php74` comes with by default I have to install it and run `php -m` or [dig through source code](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/7.4.nix#L12...L16).

**Expected behavior**
A clear and concise description of what you expected to happen.

Maybe the [nixpkgs manual entry on `php`](https://nixos.org/manual/nixpkgs/stable/#sec-php) could list this information :thinking:

**Notify maintainers**

@NixOS/php

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Current `stable` manual, which is NixOS `20.09`.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: php
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105161

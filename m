From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bashdb: fails to build on bash-5 (supports only bash-4)
Date: Sun, 26 Sep 2021 17:12:56 +0000
Message-ID: <139552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139552
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bashdb` fails build as  https://hydra.nixos.org/build/154344775:

```
configure: WARNING: You have Bash GNU bash, version 5.1.8(1)-release (x86_64-pc-linux-gnu)
...
configure: error: This package is only known to work with Bash 4.1-4.4.
```

Should we force package to `bash_4`, or maybe remove it?

### Notify maintainers

No maintainer. 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bashdb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139552

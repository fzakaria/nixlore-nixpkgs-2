From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install: add option to *not* add `auto?trusted=1` to extra-substituters
Date: Thu, 04 Feb 2021 18:16:53 +0000
Message-ID: <111947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111947
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the ~~bug~~ feature request**
If installing NixOS from a slow installation medium, it can be *much* faster to install by downloading from `cache.nixos.org` even if it's already available in the installation medium's store. (from several minutes to several seconds)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: installer
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111947

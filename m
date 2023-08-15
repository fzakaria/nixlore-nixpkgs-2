From: "puredanger" <puredanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clojure package is moving to new download location
Date: Tue, 15 Aug 2023 21:16:41 +0000
Message-ID: <249396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249396
X-GitHub-Login: puredanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hello, I'm the Clojure CLI developer. The clojure downloads are moving from download.clojure.org to using GitHub releases at https://github.com/clojure/brew-install as the primary download location as of version 1.11.1.1386.

This file needs to be updated with the new link in line 9:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/clojure/default.nix

This line should now be:

```
url = "https://github.com/clojure/brew-install/releases/download/${finalAttrs.version}/clojure-tools-${finalAttrs.version}.tar.gz";
```

Everything else is staying the same.

### Notify maintainers

@jlesquembre 
@thiagokokada

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249396

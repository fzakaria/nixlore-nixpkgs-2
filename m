From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP xsl extension broken
Date: Tue, 01 Jun 2021 17:35:12 +0000
Message-ID: <125264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125264
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Install php with xsl extension

**To Reproduce**
Steps to reproduce the behavior:
PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/frr0k4dmfd02y4b6nq7shpw3q4gcjb7s-php-xsl-7.4.16/lib/php/extensions/xsl.so' (tried: /nix/store/frr0k4dmfd02y4b6nq7shpw3q4gcjb7s-php-xsl-7.4.16/lib/php/extensions/xsl.so (/nix/store/frr0k4dmfd02y4b6nq7shpw3q4gcjb7s-php-xsl-7.4.16/lib/php/extensions/xsl.so: undefined symbol: dom_node_class_entry), /nix/store/6r68y0fcr9k50lznk493w7iwh6jgna17-php-7.4.16/lib/php/extensions//nix/store/frr0k4dmfd02y4b6nq7shpw3q4gcjb7s-php-xsl-7.4.16/lib/php/extensions/xsl.so.so (/nix/store/6r68y0fcr9k50lznk493w7iwh6jgna17-php-7.4.16/lib/php/extensions//nix/store/frr0k4dmfd02y4b6nq7shpw3q4gcjb7s-php-xsl-7.4.16/lib/php/extensions/xsl.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
PHP 7.4.16 (cli) (built: Mar  2 2021 10:35:27) ( ZTS )
Copyright (c) The PHP Group
Zend Engine v3.4.0, Copyright (c) Zend Technologies
    with Zend OPcache v7.4.16, Copyright (c), by Zend Technologies

**Expected behavior**
The extension is installed without errors

**Screenshots**

**Additional context**


**Notify maintainers**


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-0.bpo.3-amd64, Ubuntu, 21.04 (Hirsute Hippo)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.05pre273941.a2b0ea6865b"`
 - channels(dev): `"nixpkgs-21.05pre286880.7cb76200088"`
 - channels(projector-user): `"nixpkgs-21.05pre282843.dcdf30a78a5"`
 - nixpkgs: `/home/dev/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: php
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125264

From: "csjab" <csjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve search quality
Date: Tue, 04 Apr 2023 23:39:13 +0000
Message-ID: <224734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224734
X-GitHub-Login: csjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

An existing package named like "foo-bar" is not returned as a result of searching for "foo_bar", and vice versa.


### Steps to reproduce

Examples:
* [Search for "zookeeper-mt"](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=zookeeper-mt) gives no results, even though [there is a "zookeeper_mt" package](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=zookeeper_mt)

* [Search for "reorder_python_imports"](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=reorder_python_imports) gives no results, even though [there is a "reorder-python-imports" package](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=reorder-python-imports)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224734

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing licenses in wordpressPackages set
Date: Mon, 21 Nov 2022 12:55:29 +0000
Message-ID: <202191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202191
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package with `wordpressPackages` that are automatically fetched carry no license.


### Steps to reproduce

````
nix-repl> wordpressPackages.plugins.gutenberg.meta.license
error: attribute 'license' missing

       at «string»:1:1:

            1| wordpressPackages.plugins.gutenberg.meta.license
             | ^
````

cc @onny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202191

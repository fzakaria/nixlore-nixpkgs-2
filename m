From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginxModules have no metadata, no licensing information
Date: Mon, 21 Nov 2022 23:28:44 +0000
Message-ID: <202267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202267
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Packages in the nginxModules attribute set have no licensing information and no meta.

### Steps to reproduce

````
nix-repl> nginxModules.lua.meta.license
error: attribute 'meta' missing

       at «string»:1:1:

            1| nginxModules.lua.meta.license
             | ^
````


@Izorkin @ajs124 @thoughtpolice @fpletz @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202267

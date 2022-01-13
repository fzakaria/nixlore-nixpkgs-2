From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Have MySQL and Postgress ensureDatabases include an schema file, just like initialDatabases
Date: Thu, 13 Jan 2022 10:38:08 +0000
Message-ID: <154873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154873
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Being able to initialize a database directly from the Nix configuration is very useful. I used this successfully when deploying systems where there client would offer a snapshot of the data-base or initial SQL schema to load. However, when adding new data-bases to the system, which can be done by updating `ensureDatabases`, this can not be done. However, it would make sense for it to accept schemas just like `initalDatabases` does!

**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154873

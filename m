From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Tue, 12 Apr 2022 07:24:14 +0000
Message-ID: <168071.c1096241239@nixpkgs.nixlore.dev>
In-Reply-To: <168071@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#issuecomment-1096241239
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 168071` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- dyndnsc
- etebase-server (python310Packages.etebase-server ,python39Packages.etebase-server)
- mirage-im
- python310Packages.dependency-injector
- python310Packages.fastapi
- python310Packages.ormar
- python310Packages.slowapi
- python39Packages.dependency-injector
- python39Packages.fastapi
- python39Packages.json-logging
- python39Packages.ormar
- python39Packages.slowapi
- soco-cli
- theharvester

  31 packages built:

- calibre
- cozy
- etesync-dav
- gkraken
- gwe
- matrix-commander
- opsdroid
- pantalaimon
- pantalaimon-headless
- pgadmin4
- python310Packages.apsw
- python310Packages.etesync
- python310Packages.flask-admin
- python310Packages.flask-security-too
- python310Packages.matrix-nio
- python310Packages.nplusone
- python310Packages.peewee
- python310Packages.wtf-peewee
- python39Packages.apsw
- python39Packages.etesync
- python39Packages.flask-admin
- python39Packages.flask-security-too
- python39Packages.matrix-nio
- python39Packages.nplusone
- python39Packages.peewee
- python39Packages.wtf-peewee
- s3ql
- sqlite-web
- sublime-music
- vorta
- weechatScripts.weechat-matrix

All fail on master as well.
mirage-im fails due to a test failure, the harvester due to a dependency issue and the rest fail because of fastapi's failure.

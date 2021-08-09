From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cryptpad: 3.20.1 -> 4.9.0
Date: Mon, 09 Aug 2021 02:34:03 +0000
Message-ID: <133202.c894915560@nixpkgs.nixlore.dev>
In-Reply-To: <133202@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202#issuecomment-894915560
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building I noticed the following
```
/nix/store/37cqg4vgwykndi8b2sv6b0wis18mcr20-cryptpad-4.9.0/lib/node_modules/cryptpad/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/qmv0vl6qk7j51pw10dghn91k0liddcki-nodejs-14.17.4/bin/node"
```

this is using the default nodejs, we have to check if there isn't a way to override to use node12 (which is what they use according to their readme).
https://docs.cryptpad.fr/en/dev_guide/setup.html

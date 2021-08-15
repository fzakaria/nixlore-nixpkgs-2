From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sun, 15 Aug 2021 03:38:04 +0000
Message-ID: <130857.c898990448@nixpkgs.nixlore.dev>
In-Reply-To: <130857@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#issuecomment-898990448
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work!

Regarding the file permission issue. How are you trying to run neo4j ? Are you using the nixosModule or are you just trying to install the binary and run it from the cli ?
There is a nixosModule (under nixos/modules/services/databases/neo4j.nix), that explicitely configures the data directory and defines a "HOME". Is that not working as intended ? If not, feel free to post the errors, I'm happy to go through them with you.
If you have questions, feel free to post them here.

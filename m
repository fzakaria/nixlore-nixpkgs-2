From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.18.0 -> 0.18.1
Date: Sun, 06 Aug 2023 20:12:50 +0000
Message-ID: <242232.c1666958359@nixpkgs.nixlore.dev>
In-Reply-To: <242232@nixpkgs.nixlore.dev>
References: <242232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242232#issuecomment-1666958359
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TServerIntegrationTest

@happysalada is there anything in your overlays ? or any other reason why it didn't pull thrift from binary cache ?

here is object store path from latest master
`
nix build github:nixos/nixpkgs?rev=af90462b887484d323baf294ff1d2239ae463b94#thrift
`

`
ls -lah result
lrwxrwxrwx 1 kirillvr users 57 Aug  7 06:11 result -> /nix/store/86v43mql8sp4j33wg7107qm1k9zskkqg-thrift-0.18.1
`

this all on x86_64-linux

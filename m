From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: NoSQL Workbench for DynamoDB
Date: Wed, 16 Aug 2023 18:45:19 +0000
Message-ID: <154802.c1681108141@nixpkgs.nixlore.dev>
In-Reply-To: <154802@nixpkgs.nixlore.dev>
References: <154802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154802#issuecomment-1681108141
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ari-becker You can always build from the PR! No need to wait for the merge :). But, I'll try to get this pushed through.

Thanks @martinjlowm for that YAML. I've used that to upgrade the derivation to `3.7.0`.  If you have access to a `linux` machine then you can test with
```bash
ALLOW_UNFREE=1 nix build --impure github:johnrichardrinehart/nixpkgs/62b02894dcfeeb2fc7c69a7351ee91d039800e6b#nosql-workbench
```

Regarding support for other platforms. I haven't used this application in a couple of years and don't have access to a `mac`/`Windows` machine with `nix` so I can try to implement but it'll be on users to test.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/default.nix: make the manual build on more than one core
Date: Thu, 13 Apr 2023 19:23:52 +0000
Message-ID: <225921.c1507497521@nixpkgs.nixlore.dev>
In-Reply-To: <225921@nixpkgs.nixlore.dev>
References: <225921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225921#issuecomment-1507497521
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build ".#htmlDocs.nixpkgsManual"`

Try

```
nix build -f doc
```

But yeah we should give the manual an entry in `pkgs/top-level/all-packages.nix`.  Right now it has its own wonky entry point.

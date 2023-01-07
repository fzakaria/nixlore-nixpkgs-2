From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sat, 07 Jan 2023 08:38:22 +0000
Message-ID: <208752.c1374416843@nixpkgs.nixlore.dev>
In-Reply-To: <208752@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#issuecomment-1374416843
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually possible to build QOwnNotes from source, on both x86_64-darwin and aarch64-darwin:

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A qownnotes
/nix/store/164xlnby67xispdbqkjcfzb7pcnkradv-qownnotes-22.12.3
```

so I'm not sure if a binary version is better here.

EDIT: opened #209434.

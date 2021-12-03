From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] nix-serve: fix NIX_SECRET_KEY_FILE
Date: Fri, 03 Dec 2021 19:44:36 +0000
Message-ID: <148485.c985782372@nixpkgs.nixlore.dev>
In-Reply-To: <148485@nixpkgs.nixlore.dev>
References: <148485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148485#issuecomment-985782372
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
vm-test-run-nix-ssh-serve> client: must succeed: nix copy --experimental-features 'nix-command' --to ssh-ng://nix-ssh@server $(cat mach-id-path)
vm-test-run-nix-ssh-serve> client # error: unrecognised flag '--experimental-features'
```

removed it

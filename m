From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-serve: fix NIX_SECRET_KEY_FILE
Date: Fri, 03 Dec 2021 16:18:13 +0000
Message-ID: <148201.c985649313@nixpkgs.nixlore.dev>
In-Reply-To: <148201@nixpkgs.nixlore.dev>
References: <148201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148201#issuecomment-985649313
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the nix-serve test is defined wrong in all-tests.nix

```
  nix-serve = handleTest ./nix-ssh-serve.nix {};
  nix-ssh-serve = handleTest ./nix-ssh-serve.nix {};
```
nix-ssh-serve has nix copy

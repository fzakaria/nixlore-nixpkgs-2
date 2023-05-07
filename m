From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make kernel packages overridable
Date: Sun, 07 May 2023 10:58:52 +0000
Message-ID: <230498.c1537397167@nixpkgs.nixlore.dev>
In-Reply-To: <230498@nixpkgs.nixlore.dev>
References: <230498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230498#issuecomment-1537397167
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> linuxPackages.zfsUnstable.override
{ __functionArgs = { ... }; __functor = «lambda @ /home/joerg/git/nixpkgs/lib/trivial.nix:430:19»; }
```

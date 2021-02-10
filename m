From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudatoolkit_11, cudnn_cudatoolkit_11: 11.1 -> 11.2
Date: Wed, 10 Feb 2021 13:33:20 +0000
Message-ID: <112648.c776708352@nixpkgs.nixlore.dev>
In-Reply-To: <112648@nixpkgs.nixlore.dev>
References: <112648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112648#issuecomment-776708352
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated errors in the build above:

```
/nix/store/h50ypqigilk8cv8a2gvwr2x2gl6pfq8v-stdenv-linux/setup: line 803: export: write error: No space left on device
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
/nix/store/h50ypqigilk8cv8a2gvwr2x2gl6pfq8v-stdenv-linux/setup: line 803: export: write error: No space left on device
Creating directory pkg
mkdir: cannot create directory 'pkg': No space left on device
Cannot create target directory pkg
You should try option --target OtherDirectory
```

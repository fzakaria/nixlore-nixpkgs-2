From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: binaries produced by writeHaskell are killed on startup
Date: Wed, 04 Aug 2021 14:22:01 +0000
Message-ID: <132660.c892701577@nixpkgs.nixlore.dev>
In-Reply-To: <132660@nixpkgs.nixlore.dev>
References: <132660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132660#issuecomment-892701577
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm.

```yaml
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.5.0, macOS 11.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
```

Note: used `--argstr system x86_64-darwin` for that.

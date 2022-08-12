From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.4.3 -> 2.5.0
Date: Fri, 12 Aug 2022 10:33:39 +0000
Message-ID: <186249.c1212967349@nixpkgs.nixlore.dev>
In-Reply-To: <186249@nixpkgs.nixlore.dev>
References: <186249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186249#issuecomment-1212967349
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux failure seems to be unrelated to the change:

```
error: derivation '/nix/store/cc547z47b82jvwdmdnbn98z7h00pkzk1-python3-minimal-3.10.6.drv' requires non-existent output 'out' from input derivation '/nix/store/2zs22w5bglhh10j2j4cm9zbfxbh1hvnx-expat-2.4.8.drv'
```

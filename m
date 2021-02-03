From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: agda, nixos/tests/agda: LLVM error on aarch64-linux
Date: Wed, 03 Feb 2021 11:53:05 +0000
Message-ID: <111738.c772452602@nixpkgs.nixlore.dev>
In-Reply-To: <111738@nixpkgs.nixlore.dev>
References: <111738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111738#issuecomment-772452602
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how I reproduce this locally. I can do `nix-build nixos/tests/agda.nix --option system aarch64-linux --sandbox`, but then I get:

```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
[...]
error: a 'aarch64-linux' with features {} is required to build '/nix/store/w6wf7h1cqam1vy3jma072iz6lic072m0-hello-world.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

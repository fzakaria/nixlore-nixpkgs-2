From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Thu, 07 Oct 2021 15:12:22 +0000
Message-ID: <135881.c937888849@nixpkgs.nixlore.dev>
In-Reply-To: <135881@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#issuecomment-937888849
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please give some tips about how to write and run tests?

I read https://nixos.org/manual/nixpkgs/stable/#sec-package-tests, but can not figure out.

```
❯ nix-build -A hello.tests   
these derivations will be built:
  /nix/store/k7xrpk94bz0ny7ql321v0z2lwf4mhfyb-test-version.drv
these paths will be fetched (5.57 MiB download, 29.61 MiB unpacked):
  /nix/store/2yccw7959qx77a5yw612xd54mclmnxag-gmp-6.2.1
  /nix/store/3z7w87pg7xcghgdmw450qc25ws99wpfj-libiconv-50
  ...
building '/nix/store/k7xrpk94bz0ny7ql321v0z2lwf4mhfyb-test-version.drv'...
hello (GNU Hello) 2.10
/nix/store/a29vrm7h17cyxpcpaqa0m2wymidw1d59-test-version

❯ nix-build -A fetchgit.tests
error: cannot auto-call a function that has an argument without a default value ('url')

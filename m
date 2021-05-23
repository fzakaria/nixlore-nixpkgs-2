From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] llvmPackages*.clang: fix linker invocation with LLVMgold plugin
Date: Sun, 23 May 2021 15:10:25 +0000
Message-ID: <124150.c846578279@nixpkgs.nixlore.dev>
In-Reply-To: <124150@nixpkgs.nixlore.dev>
References: <124150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124150#issuecomment-846578279
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`foot.tests` which uses two different clang stdenvs and LTO work again with this:

```
/nix/store/pafaa82cyq2sjcmdd32lcygfmyzhmrgq-foot-1.7.2
/nix/store/5y32ngp3jsqlm5zcxj7lmn8za25jkk4l-foot-1.7.2
```

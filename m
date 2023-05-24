From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: KMonad
Date: Wed, 24 May 2023 11:59:07 +0000
Message-ID: <224190.c1560987267@nixpkgs.nixlore.dev>
In-Reply-To: <224190@nixpkgs.nixlore.dev>
References: <224190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224190#issuecomment-1560987267
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like kmonad needs a new release to stackage. We use Stackage LTS 20 which upstream [supports](https://github.com/kmonad/kmonad/commit/b9798a78ae2c060a03695d80168edc1c3a81a066) on its development branch, but the currently released version on hackage has outdated bounds:
```
base >=4.12.0.0 && <4.13,
lens >=4.17.1 && <4.18,
megaparsec >=7.0.5 && <7.1,
optparse-applicative >=0.14.3.0 && <0.15,
time >=1.8.0.2 && <1.9
```
@slotThe Would it be possible to upload a new release to hackage?

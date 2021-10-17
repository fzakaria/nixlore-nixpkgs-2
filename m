From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] patchutils: add 0.4.2 variant + remove meta.executable + enable tests + fix inter-dependencies by wrapping
Date: Sun, 17 Oct 2021 19:24:47 +0000
Message-ID: <141567.r781479788@nixpkgs.nixlore.dev>
In-Reply-To: <141567@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567#pullrequestreview-781479788
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran the following which all succeeded. Confirmed that the verifyPhase also ran:

```
nix build .#patchutils
nix build .#patchutils_0_3_3
nix build .#patchutils_0_4_2
```

`gitdiff` of `patchutils_0_4_2` ran succesfully:

```
result/bin/gitdiff 36802be8b12 bfe02b23205
File #1  	a/pkgs/tools/text/patchutils/generic.nix
```

Confirmed that 0.4.2 is the latest version of patchutils.

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>

From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: nightly 1873 -> 1907, canary 2440 -> 2484
Date: Thu, 11 May 2023 12:35:49 +0000
Message-ID: <225744.c1543919495@nixpkgs.nixlore.dev>
In-Reply-To: <225744@nixpkgs.nixlore.dev>
References: <225744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225744#issuecomment-1543919495
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 225744` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- citra-canary
- citra-nightly

I'm getting a hash mismatch on `compat-list`.
```
error: hash mismatch in fixed-output derivation '/nix/store/a2gm2xgfjp874cnlvkvh9rzbxafjv11v-citra-compat-list.drv':
         specified: sha256-qQkFRlIQcXToKShWilwNLR0AcENyTf073hTfvj9RNeQ=
            got:    sha256-J+zqtWde5NgK2QROvGewtXGRAWUTNSKHNMG6iu9m1fU=
error: 1 dependencies of derivation '/nix/store/zvwm0hz1xypwf79d2iycpmrd82lamlih-citra-canary-2478.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cynwnjvvwy6ga8n7rmppan1l63kqyv27-citra-nightly-1902.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ziirff01zbxcqxrhcrbbc46maakrbrzh-review-shell.drv' failed to build
```

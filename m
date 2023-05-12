From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: nightly 1873 -> 1907, canary 2440 -> 2484
Date: Fri, 12 May 2023 08:06:55 +0000
Message-ID: <225744.c1545347882@nixpkgs.nixlore.dev>
In-Reply-To: <225744@nixpkgs.nixlore.dev>
References: <225744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225744#issuecomment-1545347882
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 225744` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- citra-canary
- citra-nightly
```
error: hash mismatch in fixed-output derivation '/nix/store/lvd0m2a9r00rgw0nmwzwbgq5ybx3dh4m-citra-compat-list.drv':
         specified: sha256-iOMzlvQznLTFdo6MqL60N0ON6HlrWZEe1srWtYLi5m4=
            got:    sha256-J+zqtWde5NgK2QROvGewtXGRAWUTNSKHNMG6iu9m1fU=
error: 1 dependencies of derivation '/nix/store/968jpqmm9rrnhs1g1ll2hrdaqd7qyz0g-citra-canary-2479.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ppb1pczc2qc13638xaxclq6mk2kw282c-citra-nightly-1903.drv' failed to build
error: 2 dependencies of derivation '/nix/store/hcmqhlmawrjj05f5rmajj6r3v1jq456z-review-shell.drv' failed to build
```
I'm still getting a hash mismatch, but I got the same hash as my build attempt from yesterday. [ofborg's build](https://logs.ofborg.org/?key=nixos/nixpkgs.225744&attempt_id=f827c8ab-e76d-4315-83bd-e9aa45a21b00) is getting this hash as well.

How are you building it on your end?

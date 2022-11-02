From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_or-tools:_9.1_=E2=86=92_9.4?=
Date: Wed, 02 Nov 2022 18:00:49 +0000
Message-ID: <194337.rc1012126331@nixpkgs.nixlore.dev>
In-Reply-To: <194337.patch.503864768b60@nixpkgs.nixlore.dev>
References: <194337@nixpkgs.nixlore.dev> <194337.patch.503864768b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194337#discussion_r1012126331
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34897,9 +34897,9 @@ with pkgs;
>      python = python3;
>      # or-tools builds with -std=c++17, so abseil-cpp must

```suggestion
    # or-tools builds with -std=c++20, so abseil-cpp must
```
This should be updated right?

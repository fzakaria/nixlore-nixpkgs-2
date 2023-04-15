From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Sat, 15 Apr 2023 02:31:29 +0000
Message-ID: <225846.c1509472651@nixpkgs.nixlore.dev>
In-Reply-To: <225846@nixpkgs.nixlore.dev>
References: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1509472651
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this also fix building `androidsdk_9_0`? Recently it fails with:
```
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by emulator-check
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by emulator
```

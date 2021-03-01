From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Mon, 01 Mar 2021 16:58:44 +0000
Message-ID: <114411.c788106864@nixpkgs.nixlore.dev>
In-Reply-To: <114411@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#issuecomment-788106864
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed to patch `./tools/build/src/engine/build.sh` instead, to keep using in-tree `boost-build`.
The reason why I use `sed` instead of add a patch is to avoid multiple version-specific patches required.

If this is acceptable, we can rebase it back to `master`, since it doesn't break non-cross build anymore.

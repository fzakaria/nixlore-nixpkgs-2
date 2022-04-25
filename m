From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchSourcetimePath(Bash|Csh|Fish|Posix): init; root: fix thisroot.* setxrd.*
Date: Mon, 25 Apr 2022 16:21:07 +0000
Message-ID: <169579.c1108781643@nixpkgs.nixlore.dev>
In-Reply-To: <169579@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579#issuecomment-1108781643
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try to use `fetchpatch`, it has some parameters to modify paths and select which files to patch:
https://github.com/NixOS/nixpkgs/blob/1f117e37a20d491ae1cbde9cac114f6dbd7f217e/pkgs/build-support/fetchpatch/default.nix#L13-L16

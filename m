From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelfStable: 0.15.0 -> 0.17.2
Date: Mon, 20 Mar 2023 15:05:09 +0000
Message-ID: <211691.c1476400951@nixpkgs.nixlore.dev>
In-Reply-To: <211691@nixpkgs.nixlore.dev>
References: <211691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211691#issuecomment-1476400951
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused regressions in `emacs`, `ldc` and maybe others: https://github.com/NixOS/patchelf/issues/482

Proposed possible revert as https://github.com/NixOS/nixpkgs/pull/222207 . Might have to bring in next version via a new hydra jobset.

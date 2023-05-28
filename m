From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: switch back to release tarball
Date: Sun, 28 May 2023 14:40:37 +0000
Message-ID: <233550.c1566160154@nixpkgs.nixlore.dev>
In-Reply-To: <233550@nixpkgs.nixlore.dev>
References: <233550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233550#issuecomment-1566160154
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git` was **not** previously available. this could be viewed as a regression.

shipping the `.git` directories of all the grammars in the tarball is also a bit sketchy.

but eh, it works.

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Fri, 03 Jun 2022 14:34:20 +0000
Message-ID: <110571.c1146027378@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-1146027378
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped all `-fcommon` commits from this branch in favour of pending and merged fixes. Rebased against merge base of `staging` and `master`. I'd say branch is ready for hydra runs. We can catch up with pending `ocaml` and `openjfx` fixes when they are reviewed. I expect a few more leaf failures without them.

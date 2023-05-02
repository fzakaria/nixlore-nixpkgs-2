From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs manual packages miss autoload.
Date: Tue, 02 May 2023 10:44:26 +0000
Message-ID: <229386.c1531255621@nixpkgs.nixlore.dev>
In-Reply-To: <229386@nixpkgs.nixlore.dev>
References: <229386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229386#issuecomment-1531255621
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is to replace `trivialBuild` with `elpaBuild` (or `melpaBuild`, which uses `elpaBuild` under the hood).

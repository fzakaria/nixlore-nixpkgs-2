From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtrace: use makeFlags and standard buildPhase
Date: Sat, 17 Jun 2023 11:52:10 +0000
Message-ID: <238029.r1484777617@nixpkgs.nixlore.dev>
In-Reply-To: <238029@nixpkgs.nixlore.dev>
References: <238029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238029#pullrequestreview-1484777617
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks `mtrace` for me with `exec format error` because of an empty shebang in `./result/bin/mtrace`.

Also, this can be targeted against master directly.

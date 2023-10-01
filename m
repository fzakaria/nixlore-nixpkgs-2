From: "scm2342" <scm2342@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: launch script uses coreutils tools
Date: Sun, 01 Oct 2023 20:12:02 +0000
Message-ID: <258463.c1742188123@nixpkgs.nixlore.dev>
In-Reply-To: <258463@nixpkgs.nixlore.dev>
References: <258463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258463#issuecomment-1742188123
X-GitHub-Login: scm2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin As requested here: https://discourse.nixos.org/t/brave-autorun-not-working-brave-wrapped-line-46-exec-cat-not-found/29525/4

It is not clear to me if it should be fixed like this or in the google tools wrapper - that is why I did not post a PR before. I can investigate further where the usage of cat actually comes from. This fixes the issue for me though.

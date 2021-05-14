From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Re-enable database encryption, fixes SQLCipher
Date: Fri, 14 May 2021 00:40:21 +0000
Message-ID: <117555.c840918246@nixpkgs.nixlore.dev>
In-Reply-To: <117555@nixpkgs.nixlore.dev>
References: <117555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117555#issuecomment-840918246
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've drafted #122926 that uses an alternative approach (the nuclear `$LD_PRELOAD` option) that should give us a guarantee that this never breaks again due to a "random" dependency starting to depend on SQLite. What do you think?

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Tue, 06 Jun 2023 23:03:07 +0000
Message-ID: <234859.c1579574043@nixpkgs.nixlore.dev>
In-Reply-To: <234859@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#issuecomment-1579574043
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what’s happening with the man pages. The man page for `otool` just includes `llvm-otool.1`, which does not exist in the cctools-llvm man output. I can special case it. The pushed commit contains special-casing for `otool` and `ld64`.

Edit: Removed bit about compressed man pages.

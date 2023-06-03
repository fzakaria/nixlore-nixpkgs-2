From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 21:43:32 +0000
Message-ID: <234859.c1575209976@nixpkgs.nixlore.dev>
In-Reply-To: <234859@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#issuecomment-1575209976
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like case-insensitive HFS strikes again for `cctools-apple`

I’m using case-sensitive APFS, and I get the same error. I think the hashes changed when Apple started redirecting downloads to GitHub.

> And cctools-llvm seems to be missing machocheck, I don't think that was intentional?

I only linked binaries corresponding to ones Apple ships (as part of macOS or Xcode), so an omission may be intentional. However, I don’t see `macrocheck` in cctools-port, and grepping the source turns up nothing. I’m not sure what that is.

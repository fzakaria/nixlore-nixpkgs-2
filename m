From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gambit: Fails to build since deterministically built gcc PR merge
Date: Fri, 21 May 2021 10:25:32 +0000
Message-ID: <123685.c845851093@nixpkgs.nixlore.dev>
In-Reply-To: <123685@nixpkgs.nixlore.dev>
References: <123685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123685#issuecomment-845851093
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!  It gets as far as the illegal instruction on master now.

@baloo Any thoughts on how that PR could make gambit fail with "Illegal instruction: 4"?  Is the deterministic gcc somehow pinned to an architecture or does it make weird executables?

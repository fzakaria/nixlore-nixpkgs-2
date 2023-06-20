From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: mark broken for MIPS64 with unspecified ABI
Date: Tue, 20 Jun 2023 08:25:23 +0000
Message-ID: <237780.c1598339129@nixpkgs.nixlore.dev>
In-Reply-To: <237780@nixpkgs.nixlore.dev>
References: <237780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237780#issuecomment-1598339129
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for tracking this down.

I was able to reproduce the problem (both mips64 and mips64el).  I think @trofi had the right solution with 6cec03027a07162b1fe1d5bfd61c98e98eb5c316.  I also was able to verify that his 6cec03027a07162b1fe1d5bfd61c98e98eb5c316 fixes it.

Could we do that instead?  I've opened https://github.com/NixOS/nixpkgs/pull/238716 to do that.

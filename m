From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `i686`: with and without SSE2
Date: Sat, 31 Jul 2021 14:17:09 +0000
Message-ID: <132217.c890355271@nixpkgs.nixlore.dev>
In-Reply-To: <132217@nixpkgs.nixlore.dev>
References: <132217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132217#issuecomment-890355271
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe allow SSE2 for `i686` but not to `i586` and below?

Then `pkgsi686Linux` (32 bit packages intended to run on x86_64) will be compiled with the assumption that there is SSE2

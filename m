From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: if hostPlatform.isPower64, configure with "--with-long-double-64"
Date: Wed, 27 Apr 2022 04:22:47 +0000
Message-ID: <170402.c1110523366@nixpkgs.nixlore.dev>
In-Reply-To: <170402@nixpkgs.nixlore.dev>
References: <170402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170402#issuecomment-1110523366
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting gcc, mpfr, and glibc to play nice together with anything other than the nonstandard IBM doubles is a major struggle.  I'm shelving this for now and will simply mark packages with `doCheck=false` where the tests fail due to nonstandard floating point weirdness.

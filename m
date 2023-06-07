From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fft: unmark broken
Date: Wed, 07 Jun 2023 00:36:36 +0000
Message-ID: <233884.c1579655519@nixpkgs.nixlore.dev>
In-Reply-To: <233884@nixpkgs.nixlore.dev>
References: <233884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233884#issuecomment-1579655519
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 It looks like the test suite failed for `fft` on x86_64-linux in ofborg:

https://github.com/NixOS/nixpkgs/pull/233884/checks?check_run_id=14058426877

I wonder if this is an expected error?  (In which case, you could mark the package as `dontCheck` and create an issue upstream about the incorrect error.)

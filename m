From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.dm-haiku` build failure on x86_64-linux as of `6140c314`
Date: Sun, 17 Apr 2022 07:15:46 +0000
Message-ID: <169021.c1100820522@nixpkgs.nixlore.dev>
In-Reply-To: <169021@nixpkgs.nixlore.dev>
References: <169021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169021#issuecomment-1100820522
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dup of https://github.com/NixOS/nixpkgs/issues/169020 

I'm looking for existing issues based on a hash of pname-version and the last 10 log lines (with timing info removed)... but unfortunately it seems that's still not enough in some cases. In this case, the test suite seems to be stochastic: 15 tests are failing in one run, while only 7 are failing in the other... very annoying!

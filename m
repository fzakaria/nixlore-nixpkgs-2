From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Tue, 15 Dec 2020 08:04:11 +0000
Message-ID: <102251.c745123384@nixpkgs.nixlore.dev>
In-Reply-To: <102251@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#issuecomment-745123384
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an idea for a different approach - what if this logic is moved to the cc-wrapper script, so that the random seed can depend on the input files? Then we can follow GCC's recommendation to use a different seed for each file.

Anyway, the suggested trimmed seed seems to work for me so I will submit a patch.

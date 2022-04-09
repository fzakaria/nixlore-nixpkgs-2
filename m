From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pycurl` building failed
Date: Sat, 09 Apr 2022 11:32:30 +0000
Message-ID: <167971.c1093941477@nixpkgs.nixlore.dev>
In-Reply-To: <167971@nixpkgs.nixlore.dev>
References: <167971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167971#issuecomment-1093941477
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, we did the same.
I investigated more and found https://github.com/curl/curl/issues/8582 and https://github.com/curl/curl/issues/8559

This seems to be the fix:
https://github.com/curl/curl/issues/8559#issuecomment-1061757184

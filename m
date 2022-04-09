From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pycurl` building failed
Date: Sat, 09 Apr 2022 11:38:30 +0000
Message-ID: <167971.c1093945286@nixpkgs.nixlore.dev>
In-Reply-To: <167971@nixpkgs.nixlore.dev>
References: <167971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167971#issuecomment-1093945286
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No not yet.
https://patch-diff.githubusercontent.com/raw/curl/curl/pull/8560.patch
is probably the patch file (generated from https://github.com/curl/curl/pull/8560) you are looking for. Adding this to `curl` should fix the issue. 
I don't have time right now, so if you want to create the PR, I'd be happy :smile:

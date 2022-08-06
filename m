From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Sat, 06 Aug 2022 14:38:40 +0000
Message-ID: <185124.c1207225927@nixpkgs.nixlore.dev>
In-Reply-To: <185124@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#issuecomment-1207225927
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit history looks OK to me now.

I've checked again with `nix-build --check`, and `arrow-cpp` and `python310Packages.pyarrow` still build for me in Darwin (x86_64, with sandbox enabled).

I have no idea why all test executables of `arrow-cpp` fail on ofborg for x86_64-darwin with `Illegal instruction: 4`, and I cannot reproduce it, since it works for me.

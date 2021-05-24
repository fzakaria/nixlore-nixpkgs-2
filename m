From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin/make-bootstrap-tools: move "lib" from install name to rpath
Date: Mon, 24 May 2021 22:28:56 +0000
Message-ID: <124228.c847392657@nixpkgs.nixlore.dev>
In-Reply-To: <124228@nixpkgs.nixlore.dev>
References: <124228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124228#issuecomment-847392657
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have solved two of my problems. I cherry-picked this commit then generated an LLVM 11 bootstrap-tools (from LLVM 7 bootstrap-tools and stdenv, this part already worked). I then used this LLVM 11 bootstrap-tools in generating another LLVM 11 bootstrap-tools, this time based on an LLVM 11 stdenv. Another step closer to LLVM 11 stdenv for x86_64 darwin! \o/

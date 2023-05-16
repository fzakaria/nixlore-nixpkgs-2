From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rocm-llvm-llvm` build failure on x86_64-linux as of `a3fe0933`
Date: Tue, 16 May 2023 23:35:50 +0000
Message-ID: <231777.c1550487677@nixpkgs.nixlore.dev>
In-Reply-To: <231777@nixpkgs.nixlore.dev>
References: <231777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231777#issuecomment-1550487677
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sadly this seems to be a sporadic issue with GitHub Actions runners which apparently have quite limited disk space. If this issue persists, I may need to revisit how I'm running this CI...

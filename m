From: "arriven" <arriven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint does not build on darwin-x86_64 - undefined symbols
Date: Sun, 17 Apr 2022 05:30:03 +0000
Message-ID: <168984.c1100807742@nixpkgs.nixlore.dev>
In-Reply-To: <168984@nixpkgs.nixlore.dev>
References: <168984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168984#issuecomment-1100807742
X-GitHub-Login: arriven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is related to this commit in upstream go https://github.com/golang/go/commit/6027b2183d9a63a11f92d392fd2296e7b88402fc
Also upstream issue for which that commit was introduced https://github.com/golang/go/issues/49616

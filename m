From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Tue, 30 Nov 2021 06:05:08 +0000
Message-ID: <146583.c982315578@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-982315578
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I opened a separate PR to add the missing depsHostHost splicing functionality here: https://github.com/NixOS/nixpkgs/pull/147983

Personally I like the idea of fixing this as-is and then switching to depsHostHost splicing in a followup PR to staging, unless there's a technical reason not to.

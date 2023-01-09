From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Mon, 09 Jan 2023 22:56:42 +0000
Message-ID: <194634.c1376449907@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1376449907
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  especially if now alternate PRs are popping open assuming this isn't already in progress!

Cool it is doing progress. I compared the two PR: and this PR does more than init at llvm 15.0.6, it contains a lot of patch I didn't have to do (Have I tested enough ? or maybe cruft from 15.0.0-15.0.5 ?), code movement, polly. From my point of view PR should focus on one thing so we can merge them quickly (improvement can wait). My PR has a working compiler on x86_64-linux and x86_64-darwin. Only lldb is not fixed on `x86_64-darwin` I think I will do the same patch that @rrbutani so I don't fix in my PR. Also lldb is not required to unlock other waiting issue. So now if this PR is reach quick enough a clean state I can close my PR.

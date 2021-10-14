From: "rgnns" <rgnns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-format: init at 0.50400.0
Date: Thu, 14 Oct 2021 22:20:58 +0000
Message-ID: <141422.c943782658@nixpkgs.nixlore.dev>
In-Reply-To: <141422@nixpkgs.nixlore.dev>
References: <141422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141422#issuecomment-943782658
X-GitHub-Login: rgnns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns sorry. I was trying to get `swift` package to build for darwin but had no luck. I wasn't even able to build it natively for 5.3.2 so I can't really test if it will work then. Since this is for `swift-format` 5.4.2 it should probably expect that version of Swift to be installed in the system. I removed the `--cache-path` argument and perhaps this will work for you, but ideally I'll be able to sort out building the swift compiler to avoid this compatibility issue.

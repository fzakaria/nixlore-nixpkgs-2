From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Fri, 07 Oct 2022 01:18:17 +0000
Message-ID: <194310.c1270987076@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1270987076
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided on the latter option (hoisting `curl-impersonate-{chrome,ff}` to top-level attrset) and fixed a few other things for macOS

I've successfully tested this on macOS now, but `curl-impersonate-ff` won't find the CA store by default until #194844 lands in master. That PR is not a blocker though, and this PR can be merged now independently of that one

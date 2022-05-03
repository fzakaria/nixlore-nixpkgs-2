From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.82.0 -> 7.83.0
Date: Tue, 03 May 2022 14:57:05 +0000
Message-ID: <170654.c1116198290@nixpkgs.nixlore.dev>
In-Reply-To: <170654@nixpkgs.nixlore.dev>
References: <170654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170654#issuecomment-1116198290
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle debugged the failure in that other PR and it turned out to be a machine specific issue, I ran the curl build from this PR again on a different `x86_64-darwin` machine and it passed. Unfortunately I don't have an `aarch64-darwin` machine that won't exhibit the issue to test this.

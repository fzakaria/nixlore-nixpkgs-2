From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 19 Dec 2023 17:06:40 +0000
Message-ID: <167670.c1863164369@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#issuecomment-1863164369
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@messemar You do have `dotglob` enabled in the PR. I was thinking of the other point in that comment that allows avoiding the `extglob` for `rm -r !("sourceDifference.patch")`.

Which would then also work if the source has a `sourceDifference.patch` file itself.

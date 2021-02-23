From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Replace VM test
Date: Tue, 23 Feb 2021 14:56:49 +0000
Message-ID: <114048.c784260409@nixpkgs.nixlore.dev>
In-Reply-To: <114048@nixpkgs.nixlore.dev>
References: <114048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114048#issuecomment-784260409
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres Not to for packages. We have tests for the function in `lib`. I believe the installCheckPhase is meant for these types of checks against the binaries in `$out`

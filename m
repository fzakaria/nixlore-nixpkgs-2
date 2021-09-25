From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.beautifulsoup4 fails to build on Darwin
Date: Sat, 25 Sep 2021 16:01:07 +0000
Message-ID: <137678.c927141521@nixpkgs.nixlore.dev>
In-Reply-To: <137678@nixpkgs.nixlore.dev>
References: <137678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137678#issuecomment-927141521
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be fixed by #137870 (awaiting feedback so I can fix the regressions on x86_64-darwin; I'm not sure if `propagatedBuildInputs` is the right thing to use there or not) and #138059 (an alternative approach that sacrifices functionality but is less invasive and would cause fewer rebuilds).

From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] key: 2.6.3 -> 2.10.0
Date: Fri, 21 Jan 2022 10:44:15 +0000
Message-ID: <155897.r859387597@nixpkgs.nixlore.dev>
In-Reply-To: <155897@nixpkgs.nixlore.dev>
References: <155897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155897#pullrequestreview-859387597
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for doing this! I had given up on updating this package to the new gradle build...

Since the darwin failure is new, could you try to fix it or report it upstream and/or add `meta.broken = stdenv.isDarwin`?

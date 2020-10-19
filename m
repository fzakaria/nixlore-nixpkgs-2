From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microaeson: Unbreak via jailbreak
Date: Mon, 19 Oct 2020 02:38:57 +0000
Message-ID: <101008.r511377645@nixpkgs.nixlore.dev>
In-Reply-To: <101008@nixpkgs.nixlore.dev>
References: <101008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101008#pullrequestreview-511377645
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like it builds fine, thanks for fixing this up and leaving a PR link in the comments.

This isn't too important, but in the future, the commit message should be something like `haskellPackages.microaeson: Unbreak via jailbreak` so that things like @GrahamcOfBorg know that `microaeson` can be found in `haskellPackages`, instead of on the top-level.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 23 Jun 2021 06:30:10 +0000
Message-ID: <127736.c866567125@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-866567125
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on this! I think all of these changes to the shell (or bashish) scripts are reasonable on their own. Any stats on comparisons to bash would be interesting, though.

That varSlice part can probably be rewritten based on the todo. It should just return 0 if $pkg is in the $var map.

From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: discard context of lock file contents
Date: Wed, 28 Dec 2022 20:56:46 +0000
Message-ID: <182980.c1366911399@nixpkgs.nixlore.dev>
In-Reply-To: <182980@nixpkgs.nixlore.dev>
References: <182980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182980#issuecomment-1366911399
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this as the root issue is fixed in Nix 2.12 and the issue was only reproducible if you had derivations laying around your nixpkgs checkout anyway, as explained in https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1345537787.

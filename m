From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: use shellcheck only where supported
Date: Sat, 05 Aug 2023 18:28:47 +0000
Message-ID: <240348.r1563985684@nixpkgs.nixlore.dev>
In-Reply-To: <240348@nixpkgs.nixlore.dev>
References: <240348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240348#pullrequestreview-1563985684
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note that the current approach will stop working after #243619. Seems like we will need to invent a completely new approach for this sort of thing then (i.e. some way to check if GHC can be bootstrapped in the context of the current package set(s)).

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>

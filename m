From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lit: 13.0.0 -> 14.0.0
Date: Sat, 19 Mar 2022 05:48:01 +0000
Message-ID: <164159.c1072947913@nixpkgs.nixlore.dev>
In-Reply-To: <164159@nixpkgs.nixlore.dev>
References: <164159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164159#issuecomment-1072947913
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debating including psutil as it's optional but useful re:lit for giving tests timeouts, and at least one (out-of-tree) project expects this.

Leave it out for now.

Can tackle later if useful.  And maybe there's a reason to not include (compat, new bugs, new failures due to tests unlocked by this, dependency changes esp wrt bootstrap, etc.).

It doesn't seem too problematic (added and built some stuff that uses this `lit`), FWIW, but just bump for now :).

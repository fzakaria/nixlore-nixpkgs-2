From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup.sh: verify that `find` is from findutils
Date: Wed, 15 Jun 2022 19:09:03 +0000
Message-ID: <177693.c1156828097@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693#issuecomment-1156828097
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I thought it was abuild that was expecting find with printf. I don't see -printf in the fixLibtool PR.

So putting it here _may_ be at the wrong layer, but not sure where to put it then. And I agree we don't want conflicting binaries in stdemv regardless.

From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/mkDerivation: derive pname and version when not given
Date: Wed, 26 May 2021 17:20:09 +0000
Message-ID: <124520.c848963036@nixpkgs.nixlore.dev>
In-Reply-To: <124520@nixpkgs.nixlore.dev>
References: <124520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124520#issuecomment-848963036
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't break anything, unless anyone is explicitly depending on `pname` or `version` not being set somewhere. Is it major enough for a release notes entry? Do we want to backport this to 21.05?

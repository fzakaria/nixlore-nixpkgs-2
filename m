From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Wed, 04 Jan 2023 15:53:07 +0000
Message-ID: <204303.c1371103225@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1371103225
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a issue with that is the use of // so we won't get errors about duplicate attrs and the RHS will override the LHS

@Artturin - I'm a bit late in responding to this, but don't we have `lib.attrsets.unionOfDisjoint` for this reason (which throws when the sets intersect) if we wanted to go the route of that POC you posted above?

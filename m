From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Wed, 09 Feb 2022 14:09:24 +0000
Message-ID: <158781.c1033800027@nixpkgs.nixlore.dev>
In-Reply-To: <158781@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#issuecomment-1033800027
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Creates objects that have overlay-based private attrs in their closure.

I think this needs more explanation. What are "objects" here? Is the goal to turn Nix into an object-oriented language? In that case, it sounds like a classic case of the [Lisp Curse](http://www.winestockwebdesign.com/Essays/Lisp_Curse.html), namely implementing language features in library code. IMHO such features tend to make it harder to understand Nixpkgs.

Maybe it's better to discuss the big goal in an RFC?

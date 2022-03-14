From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Engineering apps
Date: Mon, 14 Mar 2022 14:12:56 +0000
Message-ID: <164019.c1066843971@nixpkgs.nixlore.dev>
In-Reply-To: <164019@nixpkgs.nixlore.dev>
References: <164019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164019#issuecomment-1066843971
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if you have packages that are never the dependencies of other packages in nixpkgs (as games usually are) then I think its appropriate to maintain an external repository. Keep in mind that then you lose the automation and caching that we have for the monorepo. Otherwise I doubt anyone will tell you to keep packages out of the tree.

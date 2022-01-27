From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Thu, 27 Jan 2022 23:28:26 +0000
Message-ID: <157070.r865543536@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#pullrequestreview-865543536
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

not sure it's a good idea to have this without also having postmerge functions be explicitly orderable (as if by `mkOrder`). also very much not a fan of the proliferation of `'` in `mergeDefinitions`, that's a footgun waiting to go off at someone.

From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Sat, 29 Jan 2022 17:25:29 +0000
Message-ID: <157046.c1024952331@nixpkgs.nixlore.dev>
In-Reply-To: <157046@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#issuecomment-1024952331
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

erf, eval is failing because `mkPackageOption` wasn't added to the default lib exports. will have to make a PR to fix that. in the meantime, can you squash everything down to two commits (one for adding the maintainer entry, one for the rest)?

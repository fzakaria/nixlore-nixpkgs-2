From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Fri, 08 Oct 2021 11:52:08 +0000
Message-ID: <140701.c938580430@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-938580430
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't finish the nixpkgs-review, due to `git` hanging forever on trying to build (it's not related, but I'm afraid I won't be able to verify with my machine).

Regarding the problem of updating source and not the sha-256, perhaps the solution should just be to have update scripts for these packages ? Of course, an error can still be made, but it would reduce the potential of such mistakes.

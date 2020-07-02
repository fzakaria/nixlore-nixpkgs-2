From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firestarter: hash mismatch
Date: Thu, 02 Jul 2020 00:42:41 +0000
Message-ID: <91866.c652714583@nixpkgs.nixlore.dev>
In-Reply-To: <91866@nixpkgs.nixlore.dev>
References: <91866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91866#issuecomment-652714583
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I can reproduce the issue locally
* It used to build previously https://github.com/NixOS/nixpkgs/pull/72334#pullrequestreview-309790046
* The current `firestarter.src` is not in the Hydra cache because `firestarter` was never built by Hydra, so, unless someone else has the `/nix/store/az95sr2aj3rcwyhp3wxy84zyx88x5kcy-source`, we can't compare
* Upstream tag doesn't appear to be updated, git repo doesn't use export-subst

It is not clear to me what has happened here.

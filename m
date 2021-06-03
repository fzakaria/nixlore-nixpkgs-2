From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix derivations setting `createFindlibDestdir` in `nix-shell`
Date: Thu, 03 Jun 2021 10:33:18 +0000
Message-ID: <121992.c853768627@nixpkgs.nixlore.dev>
In-Reply-To: <121992@nixpkgs.nixlore.dev>
References: <121992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121992#issuecomment-853768627
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I acknowledge that there is a problem that should be fixed.

This PR has a QnD fix that looks OK but causes a massive rebuild so we have to double-check before merging…

PR 124504 seems much better (a lot of welcome cleaning, a thorough understanding of how to fix the issue) but the change is large thus tedious to review.

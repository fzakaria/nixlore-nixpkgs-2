From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: unbreak on `x86_64-darwin` and fix build failure on all systems due to Bash update in `nixpkgs`
Date: Tue, 17 Jan 2023 08:37:02 +0000
Message-ID: <211135.c1385025089@nixpkgs.nixlore.dev>
In-Reply-To: <211135@nixpkgs.nixlore.dev>
References: <211135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211135#issuecomment-1385025089
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it was officially marked as `broken` on `x86_64-darwin` when the package was last updated. I opened this PR to fix  that, but then also ended up fixing a different issue where an update to `bash` in `nixpkgs` caused a test for this package to fail on all systems.

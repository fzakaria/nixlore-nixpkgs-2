From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-core: disable test failing on some darwin systems
Date: Fri, 18 Mar 2022 20:26:32 +0000
Message-ID: <164769.c1072773147@nixpkgs.nixlore.dev>
In-Reply-To: <164769@nixpkgs.nixlore.dev>
References: <164769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164769#issuecomment-1072773147
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that I'd expect there to be a difference, but for completeness, I couldn't test this on `x86_64-darwin` on the current version of `master` due to `rustc` currently failing to build, but I cherry picked this commit on `nixpkgs-unstable` and it builds no problem.

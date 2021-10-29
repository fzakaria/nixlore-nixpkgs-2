From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ModuleBuild: fix cross compilation
Date: Fri, 29 Oct 2021 03:44:32 +0000
Message-ID: <142349.c954405906@nixpkgs.nixlore.dev>
In-Reply-To: <142349@nixpkgs.nixlore.dev>
References: <142349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142349#issuecomment-954405906
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zakame, thanks for your debugging!
Just to be sure, do you see a way forward for fixing `ModuleBuild` or are you out of clues for now?
Also I guess that given the number of rebuilds, this PR should target `staging` instead of `master`.

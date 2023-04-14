From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to Runpaths
Date: Fri, 14 Apr 2023 01:26:26 +0000
Message-ID: <226038.c1507803090@nixpkgs.nixlore.dev>
In-Reply-To: <226038@nixpkgs.nixlore.dev>
References: <226038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226038#issuecomment-1507803090
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, I think this PR is approximately the smallest _code_ change that satisfies https://github.com/NixOS/nixpkgs/issues/225240: e.g. no `--prepend-rpath`, and no ORIGIN to absolute path resolution, because neither was required. It is not the smallest change in terms of side effects and debt. I'm somewhat OK with merging it and observing the potential fallout. I'm open to incorporating any suggestions

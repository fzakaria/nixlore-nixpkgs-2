From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma: 3.11.0 -> 3.12.0
Date: Tue, 05 Apr 2022 14:58:37 +0000
Message-ID: <167353.c1088823441@nixpkgs.nixlore.dev>
In-Reply-To: <167353@nixpkgs.nixlore.dev>
References: <167353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167353#issuecomment-1088823441
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages updated are `nodePackages.prisma` and `prisma-engines` and not `prisma` (at top-level) as conveyed on commit message. Ideally we should be more precise on this. Each package on it's own commit. When running `nixpkgs-review pr` only prisma-engines was built. I don't know if this is related. I'm still trying to understand.

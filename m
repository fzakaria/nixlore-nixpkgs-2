From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Mon, 31 Jul 2023 16:46:39 +0000
Message-ID: <243777.c1658756870@nixpkgs.nixlore.dev>
In-Reply-To: <243777@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#issuecomment-1658756870
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you ok with just skipping the version check (using a hardcoded version)? That will also fail if the version mismatches, I can add a comment to clarify the intention and what to do after.

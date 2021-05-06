From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rippled: unbreak build
Date: Thu, 06 May 2021 20:10:29 +0000
Message-ID: <121950.c833827419@nixpkgs.nixlore.dev>
In-Reply-To: <121950@nixpkgs.nixlore.dev>
References: <121950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121950#issuecomment-833827419
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the way this derivation uses leaveDotGit is fundamentally unreliable, so it might need a bit of refactoring to get stable hashes.

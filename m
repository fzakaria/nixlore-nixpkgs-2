From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.8.0 -> 2.9.0
Date: Tue, 31 May 2022 09:09:37 +0000
Message-ID: <175541.c1141876001@nixpkgs.nixlore.dev>
In-Reply-To: <175541@nixpkgs.nixlore.dev>
References: <175541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175541#issuecomment-1141876001
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a general suggestion: It would be great if nixUnstable would be bumped before merging this. Our ci in nix-eval-jobs automatically bumps the nixpkgs and tests against this version. If there are any build failures we usually fix those. This pr updates nix to a newer version than nixUnstable currently is.

**Update** Nevermind. nixUnstable has been bumped yesterday.

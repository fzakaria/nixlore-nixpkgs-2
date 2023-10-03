From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.10.0 -> 3.11.0
Date: Tue, 03 Oct 2023 22:39:41 +0000
Message-ID: <256726.c1745836606@nixpkgs.nixlore.dev>
In-Reply-To: <256726@nixpkgs.nixlore.dev>
References: <256726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256726#issuecomment-1745836606
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam This was merged a little too quickly I think. I think next time we should wait for somebody to do `nixpkgs-review`, especially for packages like dune. I usually do this for my own PRs however I had a limited internet connection at the time so I wasn't able to.

As an example of more issues that went unnoticed, I had to open #258870 because this version of Dune bumped pp. This in turn broke stdune and dune-rpc.

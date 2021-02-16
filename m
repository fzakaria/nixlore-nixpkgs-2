From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Tue, 16 Feb 2021 23:19:34 +0000
Message-ID: <113230.c780180972@nixpkgs.nixlore.dev>
In-Reply-To: <113230@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#issuecomment-780180972
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `nixpkgs-review` and checking `nixosTests` as we need to go through the packages and (fix|pin) anything that fails like we did in https://github.com/NixOS/nixpkgs/pull/95885.

Also `staging-next` is very close to merging, we'll want to wait until after that happens to limit rebuilds.

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Fri, 10 Mar 2023 23:17:02 +0000
Message-ID: <219778.c1464628582@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1464628582
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feels reasonable. For the sake of documentation,  I suggest that if one later wants to reintroduce x8664Darwin support they also set up a GitHub Actions workflow that runs over a matrix of platforms and tries to update the derivation (version and hashes) via something like nix-update. And I don't expect nix-update to just work here. The whole business of conditional hashes is too bearing

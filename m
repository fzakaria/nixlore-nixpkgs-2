From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh*: 9.4p1 -> 9.5p1
Date: Sat, 07 Oct 2023 20:33:49 +0000
Message-ID: <259051.r1663106468@nixpkgs.nixlore.dev>
In-Reply-To: <259051@nixpkgs.nixlore.dev>
References: <259051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259051#pullrequestreview-1663106468
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On `x86_64-linux`, I manually tested basic functionality of all resulting binary files of `openssh`, `openssh_hpn` and `openssh_gssapi` on this branch with a positive result. 

Did not specifically test the unique features of `openssh_hpn` or `openssh_gssapi`.

`nix-build -A nixosTests.openssh` succeeds.

Reviewed-by: 6t8k <6t8k@users.noreply.github.com>

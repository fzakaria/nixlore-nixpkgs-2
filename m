From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad-testing: init at 7.0-2024-01-07
Date: Tue, 09 Jan 2024 14:57:01 +0000
Message-ID: <255271.c1883204619@nixpkgs.nixlore.dev>
In-Reply-To: <255271@nixpkgs.nixlore.dev>
References: <255271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255271#issuecomment-1883204619
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 255271` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- kicad-testing
- kicad-testing-small

Tested the update script, which seems to be working. `nix-update -u -f nixpkgs/ kicad-testing` however fails with `fatal: not a git repository`, but `nix-update -u kicad-testing`  works when workdir is nixpkgs root. I consider that issue out of scope for this PR.

LGTM

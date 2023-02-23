From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Thu, 23 Feb 2023 21:24:30 +0000
Message-ID: <209451.c1442451659@nixpkgs.nixlore.dev>
In-Reply-To: <209451@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#issuecomment-1442451659
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't exactly look like a library. And even if it is - now that we have an executable, it may be wise to also add it to `all-packages.nix` with `toPythonApplication`.

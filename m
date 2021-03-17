From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 17 Mar 2021 04:38:09 +0000
Message-ID: <105026.c800787812@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-800787812
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A rebase would be really nice to have, both to pick up fixed builds (perl 5.30 and python 3.7) and to pick up some security fixes since the last rebase. #115167 has been merged into `master`, but merges from `master` to `staging` are blocked on merge conflicts, so you might want to cherry-pick that to fix GCC.

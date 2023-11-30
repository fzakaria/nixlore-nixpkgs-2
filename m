From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Thu, 30 Nov 2023 21:44:56 +0000
Message-ID: <259068.c1834610886@nixpkgs.nixlore.dev>
In-Reply-To: <259068@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#issuecomment-1834610886
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 259068` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 26 packages marked as broken and skipped:
> 30 packages failed to build:
> 514 packages built:

The PR's contents looks sane, but why is ``torchWithRocm`` failing on python311 and not python310?

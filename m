From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/cc-wrapper: add libstdc++fs into default library path for clang
Date: Sat, 28 Jan 2023 06:46:26 +0000
Message-ID: <213021.r1273751015@nixpkgs.nixlore.dev>
In-Reply-To: <213021@nixpkgs.nixlore.dev>
References: <213021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213021#pullrequestreview-1273751015
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but could you mention in the commit message (maybe even in the title) that the extra flags are added only for clang?

Rebuilt full workstation on:
- [x] `x86_64-linux` (except chromium+firefox, still building)
- [x] `powerpc64le-linux` (except ghc, chromium+firefox, still building)

Reviewed-by: ghost <ghost@users.noreply.github.com>

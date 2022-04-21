From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: init at 1.61
Date: Thu, 21 Apr 2022 13:37:39 +0000
Message-ID: <169366.c1105218352@nixpkgs.nixlore.dev>
In-Reply-To: <169366@nixpkgs.nixlore.dev>
References: <169366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169366#issuecomment-1105218352
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The idea of a `funny: init at X.Y.Z` tells us that this commit is including something that never existed before.

This specific derivation didn't exist before. It is completely different from `snes9x-gtk`. They do share the same codebase, but use different build systems AND dependencies.

> But it does not apply here - snes9x already exists in Nixpkgs. (Indeed my reaction was "what? snes9x was not in nixpkgs already??")

My fault for not explaining this properly on the PR/commit message, but now this is clarified.

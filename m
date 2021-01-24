From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 13:14:36 +0000
Message-ID: <109477.c766346342@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#issuecomment-766346342
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some last cleanups:
- Renamed `deps.nix` to `repository.nix` (so GitHub don't hide the diffs by default)
- No more dependency on `$HOME` being set, instead use `$PUB_CACHE`
- Add `depsSha256` to `mkFlutter` so we can pass a custom version of Flutter and overwrite its SHA256 from dependencies

From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: stdenv.lib -> lib
Date: Fri, 15 Jan 2021 18:42:32 +0000
Message-ID: <109455.c761115572@nixpkgs.nixlore.dev>
In-Reply-To: <109455@nixpkgs.nixlore.dev>
References: <109455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109455#issuecomment-761115572
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a few more evaluation errors with `nix shell -f. hydra-unstable -c hydra-eval-jobs -I . pkgs/top-level/release.nix`, fixed in e2b82bcbf3fcc0afe5b7e4d8a766e6f623f42ddb.

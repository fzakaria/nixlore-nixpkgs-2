From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: Move to catch2 to support aarch64-darwin
Date: Sun, 21 Nov 2021 13:29:16 +0000
Message-ID: <146843.c974818217@nixpkgs.nixlore.dev>
In-Reply-To: <146843@nixpkgs.nixlore.dev>
References: <146843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146843#issuecomment-974818217
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arkivm 

The diffs LGTM.

If you don't mind, could you also see if the build check works on aarch64-darwin? It's currently disabled for aarch64 because the aarch64-linux builder reported failure last time.

https://github.com/NixOS/nixpkgs/blob/60b8a7ea0737c07d88443bd9628fe0b460cf1d8d/pkgs/tools/archivers/arc_unpacker/default.nix#L48-L49

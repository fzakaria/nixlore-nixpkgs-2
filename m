From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 19:43:05 +0000
Message-ID: <181723.r1057771897@nixpkgs.nixlore.dev>
In-Reply-To: <181723@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#pullrequestreview-1057771897
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

FWIW, you removed `zstd` and `xxhash` from `buildInputs`, so it falls back to the embedded copies. Do you mind adding them back? (I'm assuming it was by mistake.)

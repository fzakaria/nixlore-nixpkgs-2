From: "ak-coram" <ak-coram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 18:55:35 +0000
Message-ID: <257452.c1742168059@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742168059
X-GitHub-Login: ak-coram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danderson I think you're right about the non-stable hash, I get the same error but with another hash result compared to yours:

```
error: hash mismatch in fixed-output derivation '/nix/store/y0dj5h0hfxypv2bp4n76m87741f40rc6-source.drv':
         specified: sha256-EKvDH7RwOC4Gu/lturrfnGpzXnJ9azIwAFeuVoa6L/Y=
         got:       sha256-Zptx8tNxEU3wCTmhkHW5bVs+lwf0YvWBJl1XOCkvMmg=
error: 1 dependencies of derivation '/nix/store/756bwwxy133wki95lhw1h10cvslw9wi9-duckdb-0.9.0.drv' failed to build
```

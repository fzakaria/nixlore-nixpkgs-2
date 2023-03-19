From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rz-ghidra, jsdec: init at 0.6.0; rizin-sigdb: init at unstable-2023-02-13
Date: Sun, 19 Mar 2023 14:44:35 +0000
Message-ID: <220885.c1475280399@nixpkgs.nixlore.dev>
In-Reply-To: <220885@nixpkgs.nixlore.dev>
References: <220885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220885#issuecomment-1475280399
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~seeing as it won't compile on darwin, should I add `broken = stdenv.isDarwin`? I don't have a Mac so I can't fix this. Granted, this applies to rizin too, not just the plugins.~~ fixed using a patch

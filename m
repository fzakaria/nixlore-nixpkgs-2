From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust.lib.envVars: clean up unnecessary variables
Date: Sun, 22 Oct 2023 10:54:32 +0000
Message-ID: <260167.c1774061353@nixpkgs.nixlore.dev>
In-Reply-To: <260167@nixpkgs.nixlore.dev>
References: <260167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260167#issuecomment-1774061353
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those technically would be required if we were building a single-target compiler written in Rust that for some reason also needed to compile C code for its target.

I think `cargo-c` does this.

I definitely remember that `cargo-c` was one of the hard cross-compilation cases that drove me to add some of these environment variables.

Damn we really need cross-compilation CI.  Badly.  Otherwise we're flying blind making these sorts of decisions.

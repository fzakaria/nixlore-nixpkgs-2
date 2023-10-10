From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Tue, 10 Oct 2023 19:44:59 +0000
Message-ID: <253713.c1756116473@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1756116473
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, convenient that this is going on — I've just got Hydra to start building native bootstrap binaries for x86_64-unknown-linux-musl and aarch64-unknown-linux-musl (previously these were built, uh, not by Hydra), so if those could also be included in any bootstrap update, that'd be great!  The process should be exactly the same as for all the other platforms with native Hydra builds.

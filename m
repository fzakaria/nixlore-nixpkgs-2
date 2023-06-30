From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: --add-rpath instead of --set-rpath
Date: Fri, 30 Jun 2023 18:33:13 +0000
Message-ID: <240773.c1615048191@nixpkgs.nixlore.dev>
In-Reply-To: <240773@nixpkgs.nixlore.dev>
References: <240773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240773#issuecomment-1615048191
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe our `fixupPhase` should fail if any binaries in the outpath have unresolved `DT_NEEDED` entries in their `ELF` structures.  There would be a mechanism to override this, of course, if needed.

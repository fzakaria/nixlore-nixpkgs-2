From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p go sets GOPATH to readonly dir
Date: Fri, 12 Jun 2020 20:23:17 +0000
Message-ID: <90136.c643467989@nixpkgs.nixlore.dev>
In-Reply-To: <90136@nixpkgs.nixlore.dev>
References: <90136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90136#issuecomment-643467989
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note generally speaking this is a problem with `nix-shell` that it executes hooks that are needed during build-time, while they're typically not needed during run-time.

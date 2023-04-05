From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Add anchor redirects
Date: Wed, 05 Apr 2023 12:09:37 +0000
Message-ID: <224808.c1497383116@nixpkgs.nixlore.dev>
In-Reply-To: <224808@nixpkgs.nixlore.dev>
References: <224808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224808#issuecomment-1497383116
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it may be more useful in the medium term to have effective permalinks for all manual content (including unstable). that would mostly mean getting rid of `/manual/stable` and `/manual/unstable` urls as actual locations on the homepage and instead turning them into redirects to the current stable and unstable manuals, identified by something like the git commit hash they were built from, nix drv hash of the manual, etc

to do that meaningfully we'd have to integrate or drop all processing the nixos homepage currently does to manuals. the unprocessed manuals are already accessible on hydra, so the changes to allow this may be pretty minor?

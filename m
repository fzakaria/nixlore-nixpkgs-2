From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.poetry: 1.2.2 -> 1.3.0
Date: Mon, 12 Dec 2022 11:34:29 +0000
Message-ID: <205370.c1346322991@nixpkgs.nixlore.dev>
In-Reply-To: <205370@nixpkgs.nixlore.dev>
References: <205370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205370#issuecomment-1346322991
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it might be complicated for poetry2nix; the Poetry lock files now go as far as to specify resource hashes.

Does the `pythonImportsCheckPhase` normally just outright fail the build without an error message? The results in [the most recent x86_64-linux build](https://logs.nix.ci/?key=nixos/nixpkgs.205370&attempt_id=8fe97059-8cab-4b49-b5e6-82b4a8deaed9) seem cryptic to me with the sudden end.

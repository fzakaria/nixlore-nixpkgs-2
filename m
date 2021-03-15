From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Mon, 15 Mar 2021 17:24:24 +0000
Message-ID: <115843.c799601612@nixpkgs.nixlore.dev>
In-Reply-To: <115843@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#issuecomment-799601612
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging, we add `tzdata` as part of the 3.9+ builds. Then, it ends up with a reference in `_sysconfig....` as I showed. The zoneinfo module loads that `TZDATA` variable. Try the Nix snippet I showed, it successfully uses zoneinfo in a build.

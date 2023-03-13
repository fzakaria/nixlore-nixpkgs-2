From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octave.withPackages.statistics 1.4.2
Date: Mon, 13 Mar 2023 19:11:03 +0000
Message-ID: <220439.c1466799992@nixpkgs.nixlore.dev>
In-Reply-To: <220439@nixpkgs.nixlore.dev>
References: <220439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220439#issuecomment-1466799992
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one definitely needs an update. An update to this package is part of PR #207359, which not only updates all Octave packages, but also adds a script for nixpkgs to automatically update these packages.

I have not gotten around to fixing the last `++` issue with attribute sets on the PR, which is why this is blocked.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Tue, 11 Aug 2020 06:30:52 +0000
Message-ID: <89563.c671756117@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-671756117
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just having a lot of packages with relatively minor changes, I guess this is not much of a point given the current paradigm exhibits the same behavior.

Well, this is something, the upstream developers have to take care of. We shouldn't mess up a package's dependency graph just because we don't like it (it's fine though if we *really* have to do it, e.g. to apply CVE-relevant patches).

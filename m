From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord was updated and no longer works (again)
Date: Thu, 06 Aug 2020 20:01:00 +0000
Message-ID: <94806.c670163477@nixpkgs.nixlore.dev>
In-Reply-To: <94806@nixpkgs.nixlore.dev>
References: <94806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94806#issuecomment-670163477
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for making the Discord build somehow non-deterministic, well, Nix is designed to be deterministic. Checksums of downloaded files need to be known in advance. And besides, even if a build was somehow non-deterministic how would nix know it should download a new version when it gets released.

This is already implemented somewhat by the `update.sh`

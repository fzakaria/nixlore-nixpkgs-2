From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.terminfo: not a core pkg if cross compiling
Date: Tue, 26 Jul 2022 08:27:34 +0000
Message-ID: <182873.c1195170653@nixpkgs.nixlore.dev>
In-Reply-To: <182873@nixpkgs.nixlore.dev>
References: <182873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182873#issuecomment-1195170653
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it and my build now works without the pesky `override { vty { terminfo = ... } }` :+1:

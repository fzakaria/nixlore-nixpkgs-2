From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skawarePackages: add man page documentation ports
Date: Thu, 18 Feb 2021 21:27:11 +0000
Message-ID: <113118.c781646079@nixpkgs.nixlore.dev>
In-Reply-To: <113118@nixpkgs.nixlore.dev>
References: <113118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113118#issuecomment-781646079
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the last release, it was pretty quick, quicker than nixpkgs master updating, in fact :)

If we really worry about them being up to date, we could tie them into their respective packages' version and `throw` or mark them as broken automatically.

Also: they are separate packages and I think this is reasonably clear to the user, it is not really our responsibility to assess how well something will be maintained in the future (or at least we can't really achieve that anyways).

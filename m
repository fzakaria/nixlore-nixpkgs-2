From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sun, 02 Oct 2022 09:32:17 +0000
Message-ID: <191171.c1264595404@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1264595404
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the breakage this caused, this can easily be worked around by manually specifying `checkMeta = false;` until all outstanding issues have been resolved.

Once again: No, that is not how upstream should act. Upstream shouldn’t break users and then tell them “just use a temporary solution until we get our shit together”.

As Linus states it: “We do not break Userspace. Period.”

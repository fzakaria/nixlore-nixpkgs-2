From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: pass nixpkgs-revision instead of nixpkgs
Date: Mon, 24 Apr 2023 04:27:39 +0000
Message-ID: <226061.c1519368616@nixpkgs.nixlore.dev>
In-Reply-To: <226061@nixpkgs.nixlore.dev>
References: <226061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226061#issuecomment-1519368616
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Keeping `nixpkgs` around as a convenience method seems like a good thing, but I agree that these functions have no business depending on a whole flake, if that's what you're going for.

That was sort of the idea.  I wanted to make the manual callable from situations where you really shouldn't assume the ability to `import <nixpkgs>` (i.e. from `top-level/all-packages.nix`).

It turned out that the docs don't use that argument for anything except the revision, so the idea was to pass only that.

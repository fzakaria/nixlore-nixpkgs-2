From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Thu, 02 Jun 2022 01:41:08 +0000
Message-ID: <170355.c1144328146@nixpkgs.nixlore.dev>
In-Reply-To: <170355@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#issuecomment-1144328146
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small request: could you please put the version bump in a commit by itself that does nothing else?

Ideally in the first or last commit of the series, but if that isn't possible then in the middle is fine.

This will make things simpler for anybody with local customizations that need to be adapted as a result of this PR merging.  They will have an easier time bisecting/cherrypicking.

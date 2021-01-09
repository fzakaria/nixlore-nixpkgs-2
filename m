From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: use upstreamed patch
Date: Sat, 09 Jan 2021 18:29:33 +0000
Message-ID: <108730.c757348028@nixpkgs.nixlore.dev>
In-Reply-To: <108730@nixpkgs.nixlore.dev>
References: <108730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108730#issuecomment-757348028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see the advantage here tbh.

It is the preferred way because we do not need to maintain the patch here.

> Currently the commit is not yet merged into the upstream repository and that commit is likely GCed when/if you delete your branch (for the upstream MR).

That is not an issue. The patch is cached when it is merged and if it is merged we can always update the commit and the hash which is way easier than maintaining the patch in tree.

> I understood the policy was to upstream patches and not have them live in nixpkgs tree as much as possible. But I could be wrong :)

Yes, it is.

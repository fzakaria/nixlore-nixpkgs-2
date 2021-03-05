From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers #115028
Date: Fri, 05 Mar 2021 17:36:03 +0000
Message-ID: <115133.c791572363@nixpkgs.nixlore.dev>
In-Reply-To: <115133@nixpkgs.nixlore.dev>
References: <115133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115133#issuecomment-791572363
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I see two separate issues here:

- DMD is currently (and has been for a while) broken on nixpkgs.
- It may be desirable to pick, for each D package, which D compiler to use.

I think these can be tracked in a separate issue outside of this PR though, since this PR doesn't actually _create_ any new breakages in any packages. So this PR I think can (and should) be merged in.

@SuperSandro2000 thoughts?

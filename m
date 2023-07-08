From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Sat, 08 Jul 2023 15:06:54 +0000
Message-ID: <240808.c1627372492@nixpkgs.nixlore.dev>
In-Reply-To: <240808@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#issuecomment-1627372492
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that pijul does not have a notion of "revisions" and likewise changes in pijul are unordered.

@nrabulinski & anyone else… this same ‘issue’ applies to `darcs`. Does the `fetchdarcs` code do the same? Should there be some shared code between the two? I know this is out of scope for specifically `fetchpijul` but if features are missing in `fetchdarcs`, which isn’t touched too often, it would be nice if new ideas were expanded to help out there too.

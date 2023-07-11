From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Tue, 11 Jul 2023 14:02:14 +0000
Message-ID: <240808.c1630893114@nixpkgs.nixlore.dev>
In-Reply-To: <240808@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#issuecomment-1630893114
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal That's fair and you may be right that we could potentially reuse patch sorting logic or similar between the two, but I wonder how much utility there is in an option like `leaveDotPijul`, which is already a rather niche option when it comes to git-based repositories and I don't think the builtin git fetcher in nix leaves the .git either, at least by default?

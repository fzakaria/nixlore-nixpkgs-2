From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Thu, 18 Feb 2021 21:10:16 +0000
Message-ID: <112928.c781636664@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-781636664
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah interesting. I assumed the profile data would be human-readable so you don't have to trust it. If that's not the case and gcc doesn't parse/sanitize the profile data, then you have no protection from adversarial input. Either way, if it has to be regenerated for every version bump, then that's certainly more effort than anyone would be willing to put in.

Anyway I'd assume the 5% hit is well worth it for reproducibility. Just wanted to put the profile seed idea out there for consideration.

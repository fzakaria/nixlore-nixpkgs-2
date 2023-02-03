From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing_bcachefs: 6.1.9-unstable-2022-12-29 -> 6.1.3-unstable-2023-02-01
Date: Fri, 03 Feb 2023 08:36:31 +0000
Message-ID: <214265.c1415353137@nixpkgs.nixlore.dev>
In-Reply-To: <214265@nixpkgs.nixlore.dev>
References: <214265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214265#issuecomment-1415353137
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PedroHLC have you run the `nix-build nixpkgs/ -A nixosTests.bcachefs`? When the test succeeds, it's generally good to merge. That way a version bump is not a lot of effort.

Thanks for helping to maintain the package! :sparkles:

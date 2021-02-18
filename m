From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Thu, 18 Feb 2021 20:07:00 +0000
Message-ID: <112928.c781603599@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-781603599
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just spitballing, would it be possible to:
* pregenerate profiling data, possibly nondeterministically
* upload it to tarballs.nixos and use it as a fixed-output input to the gcc build

?

Presumably this would make gcc deterministic with no loss of performance, at the cost of more complicated infrastructure.

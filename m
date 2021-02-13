From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Sat, 13 Feb 2021 08:50:37 +0000
Message-ID: <112928.c778585757@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-778585757
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112928` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  <del>4</del> 0 packages failed to build:

  <del>3</del> 7 packages built:

- gfortran48
- gfortran49
- gfortran6
- gfortran (gfortran9)
- gfortran10
- gfortran7
- gfortran8

Edit: Failures seem to just come from nixpkgs-review building multiple copies of things at once and running out of resources.

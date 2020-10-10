From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_1: fix build on darwin
Date: Sat, 10 Oct 2020 16:03:13 +0000
Message-ID: <100012.c706571228@nixpkgs.nixlore.dev>
In-Reply-To: <100012@nixpkgs.nixlore.dev>
References: <100012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100012#issuecomment-706571228
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems sensible. I think normally people would try and keep the `stdenv` switcharoo up in `all-packages.nix`, but I can see how that would make things weird here what with needing to be able to directly reference `llvmPackages_8`...

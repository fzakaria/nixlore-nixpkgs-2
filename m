From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/basic-eval.yml: try to parallelize
Date: Thu, 31 Mar 2022 20:27:42 +0000
Message-ID: <166599.c1085069938@nixpkgs.nixlore.dev>
In-Reply-To: <166599@nixpkgs.nixlore.dev>
References: <166599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166599#issuecomment-1085069938
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/129427
> Until ofborg supports aarch64-darwin we can just run the tarball checks on GHA to make sure evaluation errors don't slip by.

`ofborg` evals `aarch64-darwin` since https://github.com/NixOS/ofborg/pull/588#issuecomment-1078451552 so we could probably remove this action now anyway.

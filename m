From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops 1.7: failed build in 23.05
Date: Wed, 22 Feb 2023 07:41:20 +0000
Message-ID: <217526.c1439561458@nixpkgs.nixlore.dev>
In-Reply-To: <217526@nixpkgs.nixlore.dev>
References: <217526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217526#issuecomment-1439561458
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because of how poetry2nix defines `bootstrapped-pip`.
cc @adisbladis @cpcloud

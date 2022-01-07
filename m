From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross bootstrapping logic fixes benefitting llvmPackages
Date: Fri, 07 Jan 2022 12:01:35 +0000
Message-ID: <153790.c1007353597@nixpkgs.nixlore.dev>
In-Reply-To: <153790@nixpkgs.nixlore.dev>
References: <153790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153790#issuecomment-1007353597
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but does not fix library discovery

Library discovery is not broken because `libgcc` is indeed not available :) We can switch to `clangUseLLVM` though which uses compiler-rt in this case (see  f16cfa1).

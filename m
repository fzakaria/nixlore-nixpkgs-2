From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sat, 12 Mar 2022 03:37:20 +0000
Message-ID: <153542.c1065804136@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1065804136
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela thanks for looking; I just rebased, so hopefully the build issue you were seeing is now fixed.

~There are some other issues I'm still investigating; in particular, `compute-sanitizer` seems to be broken (fails to attach to the process it's supposed to check).~ I've noticed that `cuda-memcheck` also seems to be broken; wondering if it's a related reason? I opened an issue for the latter: #163739

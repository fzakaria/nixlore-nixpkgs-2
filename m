From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-build: share fetch derivation between different build derivations
Date: Thu, 06 Apr 2023 00:05:27 +0000
Message-ID: <221390.c1498312111@nixpkgs.nixlore.dev>
In-Reply-To: <221390@nixpkgs.nixlore.dev>
References: <221390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221390#issuecomment-1498312111
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not? I can't find ofborg builds of the derivation on the different systems, it looks like it failed the eval?

AFAICT it only failed eval for jaxlib-bin (https://github.com/NixOS/nixpkgs/pull/219778#discussion_r1158846283). The source builds worked for me with `cudaSupport = true` and `cudaSupport = false` on x86_64-linux.

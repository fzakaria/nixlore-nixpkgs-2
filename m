From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 4.06c -> 4.08c
Date: Tue, 19 Sep 2023 18:38:09 +0000
Message-ID: <255005.c1726285579@nixpkgs.nixlore.dev>
In-Reply-To: <255005@nixpkgs.nixlore.dev>
References: <255005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255005#issuecomment-1726285579
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some light testing on the qemu mode right now: seems to be working well! :) Interestingly enough this is actually finding quite a lot of new edges that my previous instrumentation based runs didn't manage to find. Perhaps it's because the qemu variant will likely also see paths taken in e.g. libc whereas the instrumentation based variant would be oblivious to those. It's also not nearly as slow as I had expected. Maybe I should do more qemu based fuzzing in the future. :upside_down_face:

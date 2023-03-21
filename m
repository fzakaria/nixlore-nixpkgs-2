From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erlang: fix cross compilation
Date: Tue, 21 Mar 2023 01:34:04 +0000
Message-ID: <100835.c1477164522@nixpkgs.nixlore.dev>
In-Reply-To: <100835@nixpkgs.nixlore.dev>
References: <100835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100835#issuecomment-1477164522
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The erlang build system offer that option, but i did not find a way to do that nicely without having to rebuild that bootstrapping lib each time. The other solution would be to build an intermediate derivation exclusively in the case of cross compilation.

I think an intermediate derivation specifically for cross-compilation is the way to go, possibly using just the bootstrapping OTP since there are specific commands for it in its build system. I know @DianaOlympos is strapped for time, but I think I see how it can be done.

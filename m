From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deno: 1.6.3 -> 1.8.0 -> 1.8.1
Date: Fri, 26 Feb 2021 09:56:56 +0000
Message-ID: <110156.c786540966@nixpkgs.nixlore.dev>
In-Reply-To: <110156@nixpkgs.nixlore.dev>
References: <110156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110156#issuecomment-786540966
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So as an update I've learnt that `librusty_v8.a` is `libv8.a` compiled with extra bits from `src/binding.cc`

I've documented the two options, try to build on-top of `libv8.a` or build v8 + `src/binding.cc` completely from scratch in #114450

There are a couple of headers missing in version 7 of v8 so using our pre-existing builds is on-hold for now. I'll take this time to try the second option of completely from source, see how hard it is, how long it takes on my machine, etc

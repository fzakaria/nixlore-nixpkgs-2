From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Fri, 03 Sep 2021 20:21:19 +0000
Message-ID: <135789.c912789322@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#issuecomment-912789322
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `packettracer7` and `packettracer8` runs for me.

* After a *very* long/slow download I was able to run the software. It's relevant to hint the user of this long wait without feedback. Maybe using `builtins.trace` (or some other better method)?

* The package source is not an upstream channel. I don't know how nixpkgs handle this (allowed or not?). But would be nice to contact upstream and request them to make it accessible publicly at least for our use case (as a Linux distribution).

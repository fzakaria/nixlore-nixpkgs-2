From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Fri, 23 Sep 2022 00:44:59 +0000
Message-ID: <162137.c1255690479@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1255690479
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your patch specifies `48` not `47`.

Was just working on a reply with an explanation. I originally tested with a hardcoded value. The patch wasn’t working for me when I tried to test, so I updated it.

Assuming jemalloc is using the insignificant bits for its own purposes, I changed the value to 48 because that should be compatible with both actual x86_64-darwin hardware and aarch64-darwin running under Rosetta 2.

From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add AF_UNIX to allowed address families
Date: Sat, 09 Dec 2023 18:54:54 +0000
Message-ID: <259846.c1848613897@nixpkgs.nixlore.dev>
In-Reply-To: <259846@nixpkgs.nixlore.dev>
References: <259846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259846#issuecomment-1848613897
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What makes the lack of AF_UNIX uniquely impact IPv6 resolution, as described in [#251502 (comment)](https://github.com/NixOS/nixpkgs/issues/251502#issue-1867866738) ?

I don't know yet. I haven't yet been able to reproduce this in a more isolated environment. I tried modifying the ACME NixOS tests to use an IPv6-only resolver, and all the tests passed. But last time I tried, I was still able to reproduce the error in one of my NixOS containers against the live LetsEncrypt servers. Maybe the next step would be to try running a similar container config against a testing ACME server. It's on my list to figure out eventually, but it's not a priority for me to be honest.

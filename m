From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.13.2 -> 1.14.0
Date: Wed, 15 Sep 2021 14:08:40 +0000
Message-ID: <137986.c920052863@nixpkgs.nixlore.dev>
In-Reply-To: <137986@nixpkgs.nixlore.dev>
References: <137986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137986#issuecomment-920052863
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deno built and cached has version 1.13.2 rather than 1.14.0

I copied the shas for src cargo and rustyv8 and did a build and it hit the cache. Also 1.13.2. (Shouldn't happen with that tag and src sha as the Cargo.toml in the cli dir has the correct 1.14.0 version)
I added an "echo hi" so the build would avoid the cache and did a full build. Outputs 1.14.0 correctly

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 2.0.0 -> 2.0.6
Date: Sat, 06 Aug 2022 20:26:21 +0000
Message-ID: <182917.c1207278034@nixpkgs.nixlore.dev>
In-Reply-To: <182917@nixpkgs.nixlore.dev>
References: <182917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182917#issuecomment-1207278034
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, it's bad that tensorflow is broken, but that has nothing to do with the contributor/maintainer that happens to update flatbuffers. It's completely unreasonable to ask PR authors or reviewers to build hundreds of packages on their personal machine just to make sure downstream derivations are not broken, and even more unreasonable to ask them to do maintenance of those derivations if something is broken.

For a package with as many reverse transitive dependencies as flatbuffers it is reckless to target `master` without running nixpkgs-review. If running nixpkgs-review is too onerous, then one should target `staging` instead.

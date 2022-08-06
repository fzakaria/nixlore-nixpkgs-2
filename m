From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 2.0.0 -> 2.0.6
Date: Sat, 06 Aug 2022 05:55:49 +0000
Message-ID: <182917.c1207154781@nixpkgs.nixlore.dev>
In-Reply-To: <182917@nixpkgs.nixlore.dev>
References: <182917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182917#issuecomment-1207154781
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's bad that `tensorflow` is broken, but that has nothing to do with the contributor/maintainer that happens to update `flatbuffers`. It's completely unreasonable to ask PR authors or reviewers to build hundreds of packages on their personal machine just to make sure downstream derivations are not broken, and even more unreasonable to ask them to do maintenance of those derivations if something is broken.

This didn't break any policy, neither. It can target master given the number of dependencies, as it is documented; and there is no requirement to always run `nipkgs-review` before merging, it's just a suggestion to help reviews when it is reasonable to run it on personal machines.

The `master` branch is unstable, with the best effort to minimize breakage, but temporary breakage can and will occur sometimes.

And it's completely ridiculous that a _patch_ release of `flatbuffers` can break `tensorflow`. That's on the Google devs, not nixpkgs contributors.

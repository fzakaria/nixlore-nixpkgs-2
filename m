From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa: add patch for arm support
Date: Sun, 09 Jan 2022 00:25:05 +0000
Message-ID: <154071.c1008195324@nixpkgs.nixlore.dev>
In-Reply-To: <154071@nixpkgs.nixlore.dev>
References: <154071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154071#issuecomment-1008195324
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1700+ lines? Man, this is crazy! 

This is not merely a patch to fix miscompilations, this is a huge source modification.

This pull request effectively adds a whole file (an **outdated** one, [to be sure](https://github.com/jratcliff63367/sse2neon/blob/master/SSE2NEON.h#L18)) onto the upstream source.
This file should be sent to the upstream developers, not to us package managers. 
It is not our responsibility to maintain a fork disguised as a patch.

That being said, I will reject it. Many thanks for the good intentions, but we can't accept such a thing.

From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: clarify license situation with worldline again
Date: Thu, 12 Oct 2023 19:07:00 +0000
Message-ID: <254823.c1760219850@nixpkgs.nixlore.dev>
In-Reply-To: <254823@nixpkgs.nixlore.dev>
References: <254823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254823#issuecomment-1760219850
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the situation here that some source code is non-free, but there are binaries built from that source code that are MIT licensed?

Yes, that's correct, and they are included in an MIT-licensed repo that the copyright holder has explicitly said covers the binaries

> If so, if we're using the pre-built binaries, we don't need to specify unfree (but we should set `sourceProvenance`), but if we're building from source, the MIT license won't apply to our binaries.

Yep, `meta.sourceProvenance` has been set for these binaries already (and for some of the nuget deps that have native binaries)

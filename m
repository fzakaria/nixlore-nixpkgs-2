From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Wed, 04 May 2022 18:25:58 +0000
Message-ID: <137232.c1117666292@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1117666292
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I guess adding `libGL` it is. I don't quite understand what is different about it and since I don't really use Wayland at this time, I can't really check what's the problem here. I'll try to look at it later, for now it's important to have it fixed for the release.

@alexjp sorry to pester you again, I made a PR ~(https://github.com/NixOS/nixpkgs/pull/171561)~ out of it, can you double check the fix on the branch works the same for you?

From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sat, 24 Dec 2022 03:59:56 +0000
Message-ID: <206559.c1364454720@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1364454720
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, I checked and this is not buildable on darwin until we get SDK 11.3 or later. The current 11.0 is missing a few symbols in CoreMIDI. (even though they're marked macos 11+ in the apple sdk docs)
Maybe it would be worth a comment on meta.platforms?

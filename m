From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmod: 2.1.0 -> 2.4.2, bsatool2: init at 2.0.1
Date: Sun, 06 Nov 2022 19:38:20 +0000
Message-ID: <199879.c1304876698@nixpkgs.nixlore.dev>
In-Reply-To: <199879@nixpkgs.nixlore.dev>
References: <199879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199879#issuecomment-1304876698
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that a precompiled bsatool2 is fetched from portmod, and that it isn’t required. I’m a bit hesitant on keeping or removing it (knowing it could be usefull for some toying around in Skyrim. already had issue decompiled modern bsa in the past).

The other issues with fallout are all issues with the metadata repo. I’ll make a PR upstream of my change, but it won’t require change in NixPkgs, as it fetch it at runtime.

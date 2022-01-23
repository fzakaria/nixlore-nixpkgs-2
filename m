From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update Raspberry Pi packages
Date: Sun, 23 Jan 2022 21:51:30 +0000
Message-ID: <156005.c1019574503@nixpkgs.nixlore.dev>
In-Reply-To: <156005@nixpkgs.nixlore.dev>
References: <156005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156005#issuecomment-1019574503
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that for the rpi firmware package, I had to switch the fetcher to fetchurl, disable unpacking to avoid some Darwin sha256 mismatch due to FS+unicode issues that I don't understand well enough to explain. You can steal that from my PR if you want the CI to go green for this PR.

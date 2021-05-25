From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lispPackages: fix darwin builds
Date: Tue, 25 May 2021 18:31:12 +0000
Message-ID: <124402.c848113345@nixpkgs.nixlore.dev>
In-Reply-To: <124402@nixpkgs.nixlore.dev>
References: <124402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124402#issuecomment-848113345
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cl-fuse / cl-fuse-meta-fs / query-fs makes perfect sense (no upstream support for macOS — as an upstream author I can confirm I will surely gratefully accept macOS patches, but as I do not use macOS ever, I won't ever write them)

The rest also seems FFI-needing. Looks like Hydra only builds `lispPackages` on Linux, so cannot easily compare with `master`, but seems natural that these could break.

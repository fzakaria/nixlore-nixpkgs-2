From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: 3.2.1 -> 3.3.0
Date: Wed, 07 Dec 2022 10:49:13 +0000
Message-ID: <204855.c1340768675@nixpkgs.nixlore.dev>
In-Reply-To: <204855@nixpkgs.nixlore.dev>
References: <204855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204855#issuecomment-1340768675
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to include `CoreFoundation` on x86_64-darwin, while for some reason it doesn't seem needed on aarch64-darwin. We also need to use Apple SDK 11 because the package now uses [kCFURLVolumeAvailableCapacityForImportantUsageKey](https://developer.apple.com/documentation/corefoundation/kcfurlvolumeavailablecapacityforimportantusagekey/).

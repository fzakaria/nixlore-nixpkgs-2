From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 06 Sep 2023 10:00:42 +0000
Message-ID: <251706.c1708041430@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-1708041430
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm struggling to keep the dependency hash stable. I'm not really sure what's causing the inconsistency though. 

I first thought it was caused by the zip code archives, so I mirrored the archive to a tracked git repository to ensure that it's reproducible, but it still breaks anyways.

Anyone have any ideas? 
@abbradar Sorry for pinging, but I heard that you're good with Bazel :).

From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix segfaults on ppc64
Date: Sat, 31 Oct 2020 08:11:39 +0000
Message-ID: <101315.c719901196@nixpkgs.nixlore.dev>
In-Reply-To: <101315@nixpkgs.nixlore.dev>
References: <101315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101315#issuecomment-719901196
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @r-burns, I only recently got around to resurrecting NixOS on my Talos after around a year of being frustrated, but I see you've been doing good work for the platform in my absence :)

Anyway, I've definitely seen this bug breaking things, Nix itself (specifically `nix copy` IIRC, and thus the test suite) to be precise. After the version of boost used by Nix was bumped I didn't think it necessary to submit a PR because I wasn't aware that other applications were still using that version range (and I put my contribution on hold while the platform support discussion was going on, which took over a year, after which I was too annoyed to work on nixpkgs until a few days ago).

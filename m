From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: swftools-0.9.2: 17 advisories [8.8]
Date: Thu, 18 Jun 2020 17:38:13 +0000
Message-ID: <90991.c646208846@nixpkgs.nixlore.dev>
In-Reply-To: <90991@nixpkgs.nixlore.dev>
References: <90991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90991#issuecomment-646208846
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible trajectories:
1. upgrade derivation to latest changeset from [upstream github](https://github.com/matthiaskramm/swftools), in case security issues have been fixed there;
2. mark package as insecure so that users have to explicitly set `permittedInsecurePackages` to build derivation
3. remove derivation altogether from nixpkgs

As I suspect not many people are still using these tools (I personally haven't for a long time, and don't intend to in the future), I'd rather go with 3/ .

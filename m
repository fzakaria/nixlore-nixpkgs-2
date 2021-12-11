From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] barrier: 2.3.3 -> 2.4.0
Date: Sat, 11 Dec 2021 17:09:06 +0000
Message-ID: <150274.c991714930@nixpkgs.nixlore.dev>
In-Reply-To: <150274@nixpkgs.nixlore.dev>
References: <150274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150274#issuecomment-991714930
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #147857

2.4.0 makes a slightly significant change in authentication techniques, but I don't think we have much of an option not to bump, as that change _is_ the fix for two of the unresolved CVEs.

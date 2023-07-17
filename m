From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-bin: 0.5.3 -> 0.5.4; follow upstream on platforms
Date: Mon, 17 Jul 2023 15:52:45 +0000
Message-ID: <243827.c1638417850@nixpkgs.nixlore.dev>
In-Reply-To: <243827@nixpkgs.nixlore.dev>
References: <243827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243827#issuecomment-1638417850
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No-no, if an external adversary at any point manages to distinguish the impersonation from a browser instance, to have an ability to check easily where things go wrong on the line «upstream binaries in chroot» — «upstream binaries in FHSenv» — «upstream binaries with our glibc patchelf-ed» — «Nixpkgs build».

If tests end up not detailed enough for some adversarially chosen corner cases or something.

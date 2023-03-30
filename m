From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Thu, 30 Mar 2023 17:10:12 +0000
Message-ID: <219778.c1490647471@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1490647471
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just rebased, removing the now-redundant snappy commit, and happy to report that everything is building as expected on x86_64-linux. @uri-canva currently trying your "overfetch" trick from https://github.com/NixOS/nixpkgs/pull/221390 to see if we can get that landed as well.

Since this PR was opened jaxlib 0.4.7 and jax 0.4.8 have been released but I vote that we keep those upgrades to a future PR.

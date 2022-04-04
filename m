From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 21:32:32 +0000
Message-ID: <167016.c1088033929@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1088033929
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess they've been written in such a way they dynamically check whether the dependency is there, and if not, abort without error. https://stackoverflow.com/questions/3414157/how-to-optionally-depend-on-a-shared-object-with-gcc. I tried a demo, and it did not detect any cuda devices. Then, when I added libcuda to rpath, it detected my gpu and ran the demo.

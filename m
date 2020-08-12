From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Fix rpath clearing
Date: Wed, 12 Aug 2020 11:03:22 +0000
Message-ID: <95179.c672805014@nixpkgs.nixlore.dev>
In-Reply-To: <95179@nixpkgs.nixlore.dev>
References: <95179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95179#issuecomment-672805014
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good! Hydra is almost done rebuilding anyway.

To clarify why I put it in staging-next. Critical fixes can go directly to master, although that of course means during a day or so people will have to build a lot themselves so if its not critical its not preferred. In this case, staging-next was inactive (it was just merged into master, hence the failure), so pushing it there allows Hydra to build everything without affecting master users.

From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Wed, 14 Jun 2023 16:43:44 +0000
Message-ID: <202526.c1591632771@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1591632771
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it’s worth, I wanted to know how fast I can get made a `-march=znver3` to compile clang.
My benchmark – compiling SuperTuxKart (2 runs) – went from 30 s (clang compiled in default stdenv) to 31 s (clang compiled in stdenv with znver3).

At least in this case, there wasn’t much to gain.

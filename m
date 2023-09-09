From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psycopg2: cross compilation fails again
Date: Sat, 09 Sep 2023 05:55:43 +0000
Message-ID: <210265.c1712425970@nixpkgs.nixlore.dev>
In-Reply-To: <210265@nixpkgs.nixlore.dev>
References: <210265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210265#issuecomment-1712425970
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Late but splicing override issues can be worked around by overriding the package from the correct dependency set, like pkgsBuildHost.

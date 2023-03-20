From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.twisted: Disable tests using legacy algos from crypt
Date: Mon, 20 Mar 2023 07:33:06 +0000
Message-ID: <221636.c1475747815@nixpkgs.nixlore.dev>
In-Reply-To: <221636@nixpkgs.nixlore.dev>
References: <221636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221636#issuecomment-1475747815
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird that another one of the tests regressed, but only with python 3.11 and on x86_64-linux: https://hydra.nixos.org/build/213171652#tabs-buildsteps  (same single test in all three attempts on different machines)

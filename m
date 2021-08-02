From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: add wrapPythonPrograms
Date: Mon, 02 Aug 2021 13:41:04 +0000
Message-ID: <132373.c891037170@nixpkgs.nixlore.dev>
In-Reply-To: <132373@nixpkgs.nixlore.dev>
References: <132373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132373#issuecomment-891037170
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would have opted for `python3.pkgs` instead of `python3Packages` so I can override both Python and the packages with a single override, e.g. `samba4.override { python3 = python39; }`

switched all to python3Packages

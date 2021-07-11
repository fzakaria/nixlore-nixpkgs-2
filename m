From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 11 Jul 2021 02:24:12 +0000
Message-ID: <129506.c877730848@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877730848
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ModuleNotFoundError: No module named 'pkg_resources'

Ah, you're on older nixpkgs, then adding `pkgs.python3Packages.setuptools` to `nativeBuildInputs` there should fix it.

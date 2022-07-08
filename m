From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 08 Jul 2022 05:30:31 +0000
Message-ID: <179530.c1178569541@nixpkgs.nixlore.dev>
In-Reply-To: <179530@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#issuecomment-1178569541
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier You can change the path in lanch.json. Adding `"debugAdapterPath": "/nix/store/2kcmiwfxc293bnfbix78z62m1fkvdyry-python3.10-debugpy-1.6.0/lib/python3.10/site-packages/debugpy/adapter"` (on my system) should work. I thought the easiest fix it link the directory.

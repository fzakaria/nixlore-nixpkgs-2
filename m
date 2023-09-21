From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pyqtgraph 0.13.3
Date: Thu, 21 Sep 2023 19:49:07 +0000
Message-ID: <255825.c1730200914@nixpkgs.nixlore.dev>
In-Reply-To: <255825@nixpkgs.nixlore.dev>
References: <255825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255825#issuecomment-1730200914
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue may be that pyopengl does not decide which backend to load.
Try `env.PYOPENGL_PLATFORM = "egl"; # enables headless rendering during check`.

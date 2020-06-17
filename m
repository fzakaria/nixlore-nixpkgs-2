From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu documentation is installed into `share/doc/index.html`, creating conflicts
Date: Wed, 17 Jun 2020 20:46:03 +0000
Message-ID: <90486.c645615435@nixpkgs.nixlore.dev>
In-Reply-To: <90486@nixpkgs.nixlore.dev>
References: <90486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90486#issuecomment-645615435
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you just ran into the same issue I did, where qemu 5.0.0 started conflicting with fish 😆

qemu 4.2.0 also has stuff in `share/doc` but most of the files are prefixed with `qemu-` (the subfolders `interop` and `specs` aren't though). qemu 5.0.0 seems to have added more subfolders, plus an `index.html` file.

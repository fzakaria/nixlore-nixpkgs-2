From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++.so.6 from GCC requires GLIBC_2.33 but gets linked with glibc-2.32
Date: Thu, 21 Oct 2021 20:56:03 +0000
Message-ID: <138821.c948995913@nixpkgs.nixlore.dev>
In-Reply-To: <138821@nixpkgs.nixlore.dev>
References: <138821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138821#issuecomment-948995913
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have packages installed with nix-env?(other than home-manager)  if so remove them
`nix-env -q` to list them
`nix-env -e name`

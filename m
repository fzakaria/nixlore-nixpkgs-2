From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Sun, 20 Feb 2022 20:53:33 +0000
Message-ID: <156739.c1046318805@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1046318805
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin nix does not ship its own libc because only the proprietary one can work, so there cannot be a libc mismatch. But you would have problems if you tried to link other libraries, I expect.

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 17:36:33 +0000
Message-ID: <169148.c1101594792@nixpkgs.nixlore.dev>
In-Reply-To: <169148@nixpkgs.nixlore.dev>
References: <169148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169148#issuecomment-1101594792
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll see what happens if we bump `gcc10 -> gcc11` in `pkgs/development/compilers/cudatoolkit/versions.toml`

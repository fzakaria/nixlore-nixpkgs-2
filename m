From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dejavu-fonts-full` is broken (`Can't locate Font/TTF/Font.pm`)
Date: Thu, 29 Jul 2021 16:45:14 +0000
Message-ID: <131956.c889300940@nixpkgs.nixlore.dev>
In-Reply-To: <131956@nixpkgs.nixlore.dev>
References: <131956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131956#issuecomment-889300940
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you mean `dejavu_fonts.full-ttf`? 

`nix-build '.' -A dejavu_fonts.full-ttf --check` and `nixFlakes build .#dejavu_fonts.full-ttf --rebuild` build fine for me

maybe its a ca problem?

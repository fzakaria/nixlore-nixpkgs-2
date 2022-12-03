From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Sat, 03 Dec 2022 05:19:10 +0000
Message-ID: <204181.c1336065181@nixpkgs.nixlore.dev>
In-Reply-To: <204181@nixpkgs.nixlore.dev>
References: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181#issuecomment-1336065181
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build '<nixos>' -A nixosTests.noto-fonts` (or `<nixpkgs>` depending on the name of your channel), the test runs gedit, a gtk application to see if noto fonts correctly renders, this would help us isolating the problem.

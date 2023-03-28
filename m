From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newcomputermodern: init at 4.4
Date: Tue, 28 Mar 2023 07:14:03 +0000
Message-ID: <223417.c1486335556@nixpkgs.nixlore.dev>
In-Reply-To: <223417@nixpkgs.nixlore.dev>
References: <223417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223417#issuecomment-1486335556
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that New Computer Modern is already in the nixpkgs, you can try `fonts.fonts = pkgs.texlive.newcomputermodern.pkgs;` on NixOS, it is a list of derivations, but works.
I think it is automatically generated from the texlive deps.

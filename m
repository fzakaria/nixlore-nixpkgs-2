From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: nitrocli (tests contain hardcoded python-path)
Date: Wed, 06 Oct 2021 03:17:17 +0000
Message-ID: <140644.c935341117@nixpkgs.nixlore.dev>
In-Reply-To: <140644@nixpkgs.nixlore.dev>
References: <140644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140644#issuecomment-935341117
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use substituteInPlace to replace the shebang with the python shebang like is done here https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/logic/symbiyosys/default.nix#L35

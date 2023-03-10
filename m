From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: move wrapQtAppsHook to buildInputs
Date: Fri, 10 Mar 2023 17:57:53 +0000
Message-ID: <220431.c1464172686@nixpkgs.nixlore.dev>
In-Reply-To: <220431@nixpkgs.nixlore.dev>
References: <220431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220431#issuecomment-1464172686
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hooks should go in nativeBuildInputs so this is a bug somewhere else

perhaps here https://github.com/NixOS/nixpkgs/blob/0c4800d579af4ed98ecc47d464a5e7b0870c4b1f/pkgs/development/libraries/qt-5/5.15/default.nix#L226-L227

https://github.com/NixOS/nixpkgs/blob/master/doc/builders/special/makesetuphook.section.md

From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Tue, 04 Oct 2022 22:34:23 +0000
Message-ID: <194367.c1267671939@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1267671939
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tom-hodgson yeah, in general haskell-language-server from nixpkgs will not work for a project built with haskell.nix, be careful with that. You might get away with it if you don’t use TemplateHaskell.

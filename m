From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Fri, 03 Dec 2021 06:06:33 +0000
Message-ID: <147658.c985242424@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-985242424
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you provide instructions (nix expressions) to generate a failure that is fixed by this PR ? evntually a test in pkgs/applications/editors/neovim/tests.nix that fails without this PR

I couldnt do this. as the entire feature is about allowing neovim to externally download precompiled parsers. which you cannot do inside a nix environment

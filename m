From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Sat, 21 Jan 2023 15:13:59 +0000
Message-ID: <211901.c1399269189@nixpkgs.nixlore.dev>
In-Reply-To: <211901@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#issuecomment-1399269189
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh also, #211881 doesn't depend on this PR - debugpy is a dap server, not an lsp server and doesn't depend on pygls or lsprotocol (unless I'm missing something else?)

EDIT: Oh oops! You just meant jedi-language-server depends on both debugpy and lsprotocol and is failing right now - I think it makes sense to block #211881 until this is in then, thanks! :slightly_smiling_face:

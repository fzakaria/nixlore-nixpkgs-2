From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a directory-category for terminal emulators
Date: Thu, 29 Oct 2020 13:49:15 +0000
Message-ID: <101894.c718765052@nixpkgs.nixlore.dev>
In-Reply-To: <101894@nixpkgs.nixlore.dev>
References: <101894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101894#issuecomment-718765052
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The section `### APPLICATIONS/TERMINAL-EMULATORS` should have gone just before or after another section, as @berbiche suggested. Leaving it in the middle of another section is strange. The last terminal emulator in the list (`yaft`) is immediately followed by a package that is not a terminal emulator (`aldo`) without any intercalating comment. This would classify `yaft` as a terminal emulator too.
It would be wise (in a new PR) to move this block so that it stays after the section `### APPLICATIONS`, immediately before `### BLOCKCHAINS / CRYPTOCURRENCIES / WALLETS`.

From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Sun, 12 Mar 2023 12:31:56 +0000
Message-ID: <209652.c1465184662@nixpkgs.nixlore.dev>
In-Reply-To: <209652@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#issuecomment-1465184662
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, I didn't realize there was a PR open already  :disappointed:. I think I tried searching for "lspbridge" instead of "lsp-bridge" (which gave no results) and I had to [submit a patch upstream](https://github.com/manateelazycat/lsp-bridge/pull/557) before I could get byte compilation working, so I thought no one tried this yet :confused: 

@jian-lin Yep I could match how patching is done here in my PR! I was actually thinking about adding a general `patchVariables` option that would automatically update the defaults of any `defvar`/`defcustom` - but maybe for now it would be easier to do a simple find and replace without having to fully parse elisp.

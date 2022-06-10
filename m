From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Comment.nvim doesn't work when lazyloaded
Date: Fri, 10 Jun 2022 00:13:44 +0000
Message-ID: <177092.c1151737342@nixpkgs.nixlore.dev>
In-Reply-To: <177092@nixpkgs.nixlore.dev>
References: <177092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177092#issuecomment-1151737342
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not currently using comment.nvim, however, I have several thoughts

- ensure the keybinding is registered. Look for the keybinding `gcc` in the output of `:nmap`
- Perhaps it has something to do with the filetype. You mention a plain text file. However, I dont think the filetype `text` sets `commentstring`. Maybe try open `test.c` and use the keybinding (ensure that the line has text on it; it does not need to be valid)

(Also, linking your issue in case someone else is looking https://github.com/numToStr/Comment.nvim/issues/168)

From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Sat, 19 Aug 2023 10:46:29 +0000
Message-ID: <248762.c1684916576@nixpkgs.nixlore.dev>
In-Reply-To: <248762@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#issuecomment-1684916576
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to have caused a horrible performance regression for me for basic neovim usage, including keystrokes like `O`, `C-[` and others.

I'm not entirely sure what exactly changed that would make basic usage so slow, but it's probably the plugin update commit or the treesitter grammar update. Hazarding a guess it's probably the latter.

Happy to help debug. Anything in particular that would help for debugging this?

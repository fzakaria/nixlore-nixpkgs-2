From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 13 Oct 2020 17:02:48 +0000
Message-ID: <96910.c707881623@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-707881623
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You really would think no one uses this module... but I was shocked to learn that a number of people used the `httpd` submodules options before I deprecated/removed them. It goes to show you really don't know :man_shrugging:

I only wrote this module to get rid of the `httpd` submodule options (hint: these options were bad) and don't have any personal interest in maintaining/using this module. I know `nginx` is much more popular compared to `httpd` (especially in NixOS) so maybe it makes sense to do a hard break and rewrite the module for `nginx` the way you would like it, if you're willing to maintain this module in NixOS/nixpkgs... what do you think?

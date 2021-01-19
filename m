From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim-Plugin YouCompleteMe unavailable: Request Vim Compiled with python (3.6.0+) support
Date: Tue, 19 Jan 2021 10:14:43 +0000
Message-ID: <107548.c762743717@nixpkgs.nixlore.dev>
In-Reply-To: <107548@nixpkgs.nixlore.dev>
References: <107548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107548#issuecomment-762743717
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, I'd rather not have that backported since it breaks Python 2 plugins (if anyone uses them) and while doing so between releases is okay IMO, it's hard to reason that in a backport.

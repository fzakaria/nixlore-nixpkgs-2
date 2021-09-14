From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Tue, 14 Sep 2021 12:17:08 +0000
Message-ID: <136429.c919094374@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-919094374
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also why are you using vim-plug, your config doesnt seem to take advantage of it ?

The original reason was https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-466995854

> Could you share what nixpkgs you are using

With neovim built off 8b13843f4e0 (parent of this PR merge commit) everything worked fine and off ed77db85ff6 I could reproduce the error.

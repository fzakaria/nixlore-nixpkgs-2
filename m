From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: fix #76427 fallout
Date: Sat, 30 May 2020 20:56:47 +0000
Message-ID: <89196.c636384501@nixpkgs.nixlore.dev>
In-Reply-To: <89196@nixpkgs.nixlore.dev>
References: <89196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89196#issuecomment-636384501
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll keep the `share/vscode/extensions` since it seems like it's used after the PR. https://github.com/NixOS/nixpkgs/blob/319418f226ea214c3852c172e600fb8cd2aa79d9/pkgs/misc/vscode-extensions/vscodeWithConfiguration.nix#L21

Was originally suggested here https://github.com/NixOS/nixpkgs/pull/71251#discussion_r377972428.

Though I'll probably eventually(?) take a deeper look to fixup what was added.

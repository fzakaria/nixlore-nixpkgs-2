From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Sat, 09 Jan 2021 07:50:33 +0000
Message-ID: <101179.c757112509@nixpkgs.nixlore.dev>
In-Reply-To: <101179@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#issuecomment-757112509
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Just due to update of adjacent vscode extensions. Rebased.
Another issue is that currently we prefer a mass single global nodePackages to reuse packages and reduce nixpkgs tree size, but it suffers from frequent merge conflicts and a total regenerate (mass diff) of the whole file in any PR touching it.
Related: #86776

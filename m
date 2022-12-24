From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: Import patch to fix ledger/ledger#2075
Date: Sat, 24 Dec 2022 20:36:54 +0000
Message-ID: <207609.c1364581182@nixpkgs.nixlore.dev>
In-Reply-To: <207609@nixpkgs.nixlore.dev>
References: <207609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207609#issuecomment-1364581182
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the `ledger` output by setting `ledger-binary-path` to it in Emacs and using `M-x ledger-reconcile`.  Before this PR, this causes a `ledger execution failed` error, but after, the command works correctly.

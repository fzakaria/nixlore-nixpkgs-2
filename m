From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Sat, 21 Jan 2023 01:37:00 +0000
Message-ID: <191229.c1399136682@nixpkgs.nixlore.dev>
In-Reply-To: <191229@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#issuecomment-1399136682
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the purpose of this change?

I think the underscore prefix is to enable us to refer to the attribute without having to quote it, and to make the tab-completion of `nix repl` work.

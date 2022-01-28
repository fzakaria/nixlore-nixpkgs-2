From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Fri, 28 Jan 2022 17:14:17 +0000
Message-ID: <156663.c1024433207@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1024433207
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix_unstable` has become irrelevant anyway, as we're unlikely to need it between the now-frequent releases. When we do need it, it seems better to use the flake (or "legacy" import) instead, so we get the exact version we want.

That is, unless we want to call the latest release "unstable", which given the current track record isn't a bad idea.

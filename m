From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 20:37:05 +0000
Message-ID: <224008.c1492581403@nixpkgs.nixlore.dev>
In-Reply-To: <224008@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#issuecomment-1492581403
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fish and bash likely work, too, you just mixed the variables up in the previous PR https://github.com/NixOS/nixpkgs/pull/223926/files#r1154208291

Fish is working even without this PR (no idea why or how)

ZSH is broken with the copy and adapt approach (no idea why)

Bash is my daily driver and started working with this PR, just don't know why it doesn't work with nix-shell, but nixpkgs-review recognizes it properly.

From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Sat, 16 Apr 2022 04:43:37 +0000
Message-ID: <168076.c1100568007@nixpkgs.nixlore.dev>
In-Reply-To: <168076@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#issuecomment-1100568007
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would not those users be better off disabling just-in-time native compilation in their init files, while still benefiting from the packaged Emacs distribution being ahead-of-time compiled?

@axelf4  I think that's what we'll eventually end up doing, but for now the additional attribute is fine and risk-free.
We could revisit this soon after the 22.05 branch-off or in a follow-up PR and quickly relegate the `emacsNativeComp` attribute to an alias.

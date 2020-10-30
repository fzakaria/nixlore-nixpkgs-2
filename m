From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: z80: add cross-compile support
Date: Fri, 30 Oct 2020 09:31:54 +0000
Message-ID: <101993.c719446045@nixpkgs.nixlore.dev>
In-Reply-To: <101993@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993#issuecomment-719446045
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example of cross-compilation to the reMarkable tablet, looks like we would use `wrapCC` similarly https://github.com/pl-semiotics/nix-remarkable/blob/15ea031e95670c95fabeb27808446f4f3a645782/rM/toolchain-pkgs.nix#L51

From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: wrapper improvements
Date: Wed, 03 Nov 2021 13:10:58 +0000
Message-ID: <144134.c959036652@nixpkgs.nixlore.dev>
In-Reply-To: <144134@nixpkgs.nixlore.dev>
References: <144134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144134#issuecomment-959036652
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it being the default for the wrapper going forward would be good but there might be some people using this behavior either advertently or inadvertently.
Since we have the separate "unstable" wrapper maybe we just put it default there?

(e.g. swap this to default clean but leave it off for the "stable" wrapper https://github.com/NixOS/nixpkgs/blob/38028019423dbed9a18560e785f4af090ae5c834/pkgs/applications/editors/neovim/wrapper.nix#L34)

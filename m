From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: pass wrapper args only once
Date: Mon, 25 Sep 2023 09:38:59 +0000
Message-ID: <257136.c1733313493@nixpkgs.nixlore.dev>
In-Reply-To: <257136@nixpkgs.nixlore.dev>
References: <257136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257136#issuecomment-1733313493
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wont be used when generating the manifest

why? `wrapperArgsStr` is also added when wrapping the manifest:

https://github.com/NixOS/nixpkgs/blob/f4822bb295ea194a1278af287771c615636cbcbf/pkgs/applications/editors/neovim/wrapper.nix#L108

 am I missing something?

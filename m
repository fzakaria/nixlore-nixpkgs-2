From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treewide: unify `export HOME=<writable_dir>`
Date: Fri, 22 Jul 2022 05:08:57 +0000
Message-ID: <181428.c1192187664@nixpkgs.nixlore.dev>
In-Reply-To: <181428@nixpkgs.nixlore.dev>
References: <181428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181428#issuecomment-1192187664
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `export HOME=/Users/$(whoami)`
> 
> This should be removed immediately because it only works on darwin and pollutes your home directory if the sandbox is not enabled.

It is from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/xcodeenv/build-app.nix, I don't feel like touching that derivation blindly.

Looks like @svanderburg is the code owner.

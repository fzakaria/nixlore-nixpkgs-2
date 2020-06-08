From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Mon, 08 Jun 2020 14:12:49 +0000
Message-ID: <89806.c640639473@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-640639473
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running selfservice directly from /nix/store path produces:

Yes, this is an expected error, before this executable is usable on NixOS, we have to modify the ELF header accordingly: https://nixos.wiki/wiki/Packaging/Binaries

I use `wfica` with a `.ica` file almost daily and didn't encounter any issues btw.

> Try running ./util/configmgr. It starts, but some actions (e.g. adding the account) fail due to similar linking issues

I'll try to fix it soon, but I can't promise that I can test everything properly, so before we'll push this fix to master, I'll probably need your help with testing :)

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Tue, 03 Nov 2020 01:09:06 +0000
Message-ID: <101265.c720816171@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#issuecomment-720816171
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I originally rebased my other PR, it was before your build fixes.

aliases do need to be fixed
```
$ vim
The program ‘vim’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.vim
  nix-env -iA nixos.vimHugeX
```

I just developed a muscle memory around tryping vim, and a lot of my "aliases" were written in mind with this.

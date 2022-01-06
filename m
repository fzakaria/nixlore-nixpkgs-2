From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add parinfer-rust
Date: Thu, 06 Jan 2022 11:28:54 +0000
Message-ID: <153215.c1006501013@nixpkgs.nixlore.dev>
In-Reply-To: <153215@nixpkgs.nixlore.dev>
References: <153215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153215#issuecomment-1006501013
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this really needed?  You can use it already as a (neo)vim like this:
```nix
programs.neovim = {
  plugins = [pkgs.parinfer-rust];
}
```

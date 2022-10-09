From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add leap.nvim
Date: Sun, 09 Oct 2022 12:38:24 +0000
Message-ID: <195227.c1272533632@nixpkgs.nixlore.dev>
In-Reply-To: <195227@nixpkgs.nixlore.dev>
References: <195227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195227#issuecomment-1272533632
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first PR, so any feedback/directions are welcome.

Before opening this PR I included this using a plain `buildVimPlugin` with `fetchFromGitHub`.
I added the plugin in my list of vim plugins as follows, which seems to work pretty much out of the box:

```nix
{ plugin = vimLeap; type = "lua"; config = "require('leap').set_default_keymaps()"; }
```

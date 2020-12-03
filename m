From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Thu, 03 Dec 2020 13:52:30 +0000
Message-ID: <100653.c738007116@nixpkgs.nixlore.dev>
In-Reply-To: <100653@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#issuecomment-738007116
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are on NixOS, you can have nix-env only upgrade packages using derivations from the default (stable) channel by providing that channel's file:

```
nix-env -u --dry-run -f ~/.nix-defexpr/channels_root/nixos/default.nix
```

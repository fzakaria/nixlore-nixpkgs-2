From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook broken on macOS
Date: Mon, 02 Nov 2020 08:39:04 +0000
Message-ID: <102044.c720325067@nixpkgs.nixlore.dev>
In-Reply-To: <102044@nixpkgs.nixlore.dev>
References: <102044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102044#issuecomment-720325067
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this.

Does this help:

```
pwd
/Users/hannesweisbach/.nix-defexpr/channels/nixpkgs
hannesweisbach@MBP nixpkgs % ack -i patchelf ./pkgs/stdenv/darwin
hannesweisbach@MBP nixpkgs %
```

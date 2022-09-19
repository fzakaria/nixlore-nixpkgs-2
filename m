From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lapce segfaults when opening a file or folder
Date: Mon, 19 Sep 2022 22:31:55 +0000
Message-ID: <191563.c1251637783@nixpkgs.nixlore.dev>
In-Reply-To: <191563@nixpkgs.nixlore.dev>
References: <191563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191563#issuecomment-1251637783
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
~/gi/ghc:mon% nix shell nixpkgs#gsettings-desktop-schemas
~/gi/ghc:mon% nix shell nixpkgs#lapce
~/gi/ghc:mon% lapce

(lapce:28031): GLib-GIO-ERROR **: 01:31:28.564: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  lapce
```

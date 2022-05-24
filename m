From: "anatol" <anatol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add booster initramfs generator package
Date: Tue, 24 May 2022 03:02:10 +0000
Message-ID: <173437.c1135348197@nixpkgs.nixlore.dev>
In-Reply-To: <173437@nixpkgs.nixlore.dev>
References: <173437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173437#issuecomment-1135348197
X-GitHub-Login: anatol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In theory we could include a NixOS option for using booster instead in NixOS's initrd

If you provide some framework that allows integrating pluggable initrd then it should work. The framework should be able to call the initrd hooks on events like "kernel updated", "package updated". Many distros use this technique - Arch, Debian, Fedora, ...

> we'll be able to maintain 3 different initrd infrastructures

the framework itself needs to be created by nixos team. But it is relatively simple and stable codebase. I do not expect much effort to maintain this code.

As of `booster` maintenance itself - I'll be happy to do it for NixOS users the same way as I currently do for Arch/Void/Alpine users.

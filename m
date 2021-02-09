From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/availableKernelModules: add cherry hid
Date: Tue, 09 Feb 2021 16:30:06 +0000
Message-ID: <111595.c776066026@nixpkgs.nixlore.dev>
In-Reply-To: <111595@nixpkgs.nixlore.dev>
References: <111595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111595#issuecomment-776066026
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean in my personal NixOS configuration, not in nixpkgs? Yes, that certainly works and is what I'm doing currently. But other NixOS users might also have a keyboard, which requires this kernel module. Then they won't be able to type in the emergency mode or to unlock their encrypted disks without extra configuration. I found this pretty confusing until I finally figured it out.

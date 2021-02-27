From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/availableKernelModules: add cherry hid
Date: Sat, 27 Feb 2021 21:19:29 +0000
Message-ID: <111595.c787145628@nixpkgs.nixlore.dev>
In-Reply-To: <111595@nixpkgs.nixlore.dev>
References: <111595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111595#issuecomment-787145628
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look and found a simple one line change, that makes `nixos-generate-config` add kernel modules to `availableKernelModules` for all input devices currently plugged in, including my keyboard.
Do you think we should go this route rather than adding it to `availableKernelModules` by default?

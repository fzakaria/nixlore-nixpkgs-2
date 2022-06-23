From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Use schedutil by default
Date: Thu, 23 Jun 2022 08:04:40 +0000
Message-ID: <177022.c1164088043@nixpkgs.nixlore.dev>
In-Reply-To: <177022@nixpkgs.nixlore.dev>
References: <177022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177022#issuecomment-1164088043
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the "default situation" is more complicated, as the generated `hardware-configuration.nix` [defaults](https://github.com/NixOS/nixpkgs/blob/f0bb39d4b7d0feacda4a763b85947c3caf73c6df/nixos/modules/installer/tools/nixos-generate-config.pl#L102) to `ondemand` (if supported) or `powersave` (otherwise; recent Intel).

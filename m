From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-dll-fixer: remove builder.sh
Date: Wed, 24 Nov 2021 22:36:31 +0000
Message-ID: <146772.c978369933@nixpkgs.nixlore.dev>
In-Reply-To: <146772@nixpkgs.nixlore.dev>
References: <146772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146772#issuecomment-978369933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146772` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- monodevelop
- supertux-editor

  5 packages failed to build:

- gnome-sharp
- pdfmod
- picoscope
- snapdragon-profiler
- tomboy

  14 packages built:

- appindicator-sharp
- bless
- dotnetPackages.MonoAddins
- gio-sharp
- gtk-sharp-2_0
- gtk-sharp-3_0
- gtk-sharp-beans
- hyena
- mono-addins
- monoDLLFixer
- notify-sharp
- pinta
- sparkleshare
- webkit2-sharp

You can't run nix-shell on this because it tries to execute the perl file with presumable bash which fails because it can't find the use binary.

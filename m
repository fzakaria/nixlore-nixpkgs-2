From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Android 11 AOSP on nixos
Date: Fri, 13 Nov 2020 04:41:41 +0000
Message-ID: <103648.c726503793@nixpkgs.nixlore.dev>
In-Reply-To: <103648@nixpkgs.nixlore.dev>
References: <103648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103648#issuecomment-726503793
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Android build system (as of Android 11) now ignores certain environment variables by default, including `LD_LIBRARY_PATH`.  You can run `export ALLOW_NINJA_ENV=true` before building to disable this behavior.

Also, in case you aren't aware of it, [Robotnix](https://github.com/danielfullmer/robotnix) can also be used to build AOSP using Nix.

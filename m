From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Godot 4 Export Template
Date: Sun, 05 Mar 2023 05:23:55 +0000
Message-ID: <219635.c1454994295@nixpkgs.nixlore.dev>
In-Reply-To: <219635@nixpkgs.nixlore.dev>
References: <219635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219635#issuecomment-1454994295
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how to customize the `arch` flag though, like detecting the architecture in nix.

Something like `stdenv.hostPlatform.system` might help.

https://github.com/NixOS/nixpkgs/pull/218203/files#diff-182f3778f2f45f888846cdc1c0f7886d9b31dee98901373a03e958341255dd80L11
https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters

But can't the build system detect the arch?

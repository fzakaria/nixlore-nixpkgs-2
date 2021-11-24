From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Wed, 24 Nov 2021 16:39:53 +0000
Message-ID: <143836.c978045081@nixpkgs.nixlore.dev>
In-Reply-To: <143836@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#issuecomment-978045081
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure my main problem is caused by the line `openjdk17 = mkOpenjdkLinuxOnly` part in `java-packages.nix`. 

Not sure why Nix complains about the missing log, but I'm able to build that derivation directly: `nix-build /nix/store/6ixrc2y06hck2d65hhswdq0knmq6yah7-zulu11.48.21-ca-jdk-11.0.11.drv` succeeds.

From: "wsx-udscbt" <wsx-udscbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: (Pop!_OS) COSMIC Epoch Desktop Environment
Date: Tue, 25 Apr 2023 04:15:36 +0000
Message-ID: <199563.c1521132598@nixpkgs.nixlore.dev>
In-Reply-To: <199563@nixpkgs.nixlore.dev>
References: <199563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199563#issuecomment-1521132598
X-GitHub-Login: wsx-udscbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wsx-udscbt would you mind putting nix files in nix repositories, instead of upstream?

Having the nix flakes upstream not only helps with packaging, but also helps with setting up a quick development environment for Nix users to hack on the project. The cosmic-comp repo also has a CI running with the Nix flakes.
Additionally, I believe the way I packaged cosmic (by using crane) is not the preferred way for Rust packages in nixpkgs, and moving them directly here may get rejected.

>  cosmic epoch does not require meson any more. the nix files still refer to meson as nobody knows how to deal with nix files, and you as well have no time to maintain them.

Thanks for pointing out the issue, and I do notice some changes in the build process of cosmic epoch sub-repos leading to unsuccessful builds.
But I think the best way to address this is to fix the Nix flakes upstream, and setup CI in more repos to monitor the build status better.
Admittedly I don't have much time around, but I'll try to address this in the future.

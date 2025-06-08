From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Sun, 08 Jun 2025 04:51:38 +0000
Message-ID: <259641.c2953552336@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2953552336
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply. The reporter mentions that the issue is fixed in version `1.0.0~alpha.7^git20250502.1d53973` (https://github.com/pop-os/cosmic-applibrary/issues/219#issuecomment-2848593085) and it refers to this commit: https://github.com/pop-os/cosmic-applibrary/commit/1d5397307e1247662465cb40e67173b85b10153e. This commit was made _after_ the Alpha 7 got tagged and therefore it isn't fixed (in NixOS), _yet_. It will be included in the first beta, whenever it is available.

That said, _I_ don't intend to backport nor support any changes to `nixos-${stable}` for the time being. `nixos-unstable` is where it's at for developing COSMIC for the moment.

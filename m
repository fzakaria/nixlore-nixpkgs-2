From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: set meta.broken on darwin
Date: Fri, 05 Nov 2021 01:43:57 +0000
Message-ID: <144687.c961562773@nixpkgs.nixlore.dev>
In-Reply-To: <144687@nixpkgs.nixlore.dev>
References: <144687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144687#issuecomment-961562773
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, they at least make an attempt to support macOS here: https://github.com/elkowar/eww/blob/70285e0ebf928df4d78725dfb02d9eae2273630c/crates/eww/src/config/system_stats.rs#L87

Maybe meta.broken would be more accurate? Build log for convenience: https://hydra.nixos.org/build/157316717/nixlog/1

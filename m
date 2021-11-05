From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: set meta.broken on darwin
Date: Fri, 05 Nov 2021 01:58:52 +0000
Message-ID: <144687.c961568106@nixpkgs.nixlore.dev>
In-Reply-To: <144687@nixpkgs.nixlore.dev>
References: <144687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144687#issuecomment-961568106
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, they at least make an attempt to support macOS here: [elkowar/eww@`70285e0`/crates/eww/src/config/system_stats.rs#L87](https://github.com/elkowar/eww/blob/70285e0ebf928df4d78725dfb02d9eae2273630c/crates/eww/src/config/system_stats.rs#L87)
> 
> Maybe meta.broken would be more accurate? Build log for convenience: [hydra.nixos.org/build/157316717/nixlog/1](https://hydra.nixos.org/build/157316717/nixlog/1)

Eww does because it's always been an idea to support macos at some point. But frankly, not enough people care, and elkowar (the main maintainer) cannot develop for that platform.
It's at the point where you can say that it isn't supported on darwin - although I also agree that meta.broken is more fitting

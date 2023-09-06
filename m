From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 06 Sep 2023 17:34:58 +0000
Message-ID: <251706.c1708817404@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-1708817404
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carpinchomug

Thanks for the suggestion, but I think this should be a separate package. The point of the `mozc` package is solely to provide the `mozc_{server,tool}` library for other packages.

If you're looking to make a package for this, you can look at `fcitx5-mozc.nix` in this PR and this [AUR package](https://aur.archlinux.org/packages/emacs-mozc) for reference.

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6Packages.callPackage should not add qt6.qtdeclarative to dependencies
Date: Fri, 27 May 2022 13:16:33 +0000
Message-ID: <174828.c1139609583@nixpkgs.nixlore.dev>
In-Reply-To: <174828@nixpkgs.nixlore.dev>
References: <174828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174828#issuecomment-1139609583
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, `qtwayland` is not only needed to pull in `qtdeclarative`, but it's required for all GUI apps so that they work seamlessly on X11 or Wayland.

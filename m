From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Qt 6
Date: Wed, 19 Jan 2022 13:18:39 +0000
Message-ID: <108008.c1016457836@nixpkgs.nixlore.dev>
In-Reply-To: <108008@nixpkgs.nixlore.dev>
References: <108008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108008#issuecomment-1016457836
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arximboldi see #141883 - some modules are working already

i have (mostly) abandoned the PR, since personally, i dont need qt6

current bottleneck:
nix-build is not incremental, ccache/sccache needs extra work, see https://github.com/mozilla/sccache/issues/1091
... so building `qtwebengine` can be frustrating

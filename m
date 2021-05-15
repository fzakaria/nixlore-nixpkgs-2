From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hylafaxplus & nixos/hylafax: small improvements
Date: Sat, 15 May 2021 10:41:18 +0000
Message-ID: <123084.c841637867@nixpkgs.nixlore.dev>
In-Reply-To: <123084@nixpkgs.nixlore.dev>
References: <123084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123084#issuecomment-841637867
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @r-rmcgibbo for this nice tool!

>       util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.
>       Near pkgs/servers/hylafaxplus/default.nix:82:3:

Not here, as the build process collects the `agetty` path from `util-linux` and stores in in the package, to be used later at runtime.

From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dark-mode
Date: Sat, 30 Oct 2021 14:18:02 +0000
Message-ID: <143841.c955241276@nixpkgs.nixlore.dev>
In-Reply-To: <143841@nixpkgs.nixlore.dev>
References: <143841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143841#issuecomment-955241276
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick look at it and it looks like a Swift project. I don't think we have the means to build it from source, as mentioned here:

https://github.com/NixOS/nixpkgs/blob/4a7f99d55d299453a9c2397f90b33d1120669775/pkgs/os-specific/darwin/kwm/default.nix#L13

However it could be packaged in the same way as `kwm`, meaning just downloading and extracting the pre-built binary.

I don't personally use macOS anymore, so I'm not really suitable for being a maintainer of the package. Just thought it might be helpful to share my findings

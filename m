From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: support Go workspaces (or introduce buildGoWorkspace?)
Date: Sat, 26 Nov 2022 12:04:51 +0000
Message-ID: <203039.c1328034547@nixpkgs.nixlore.dev>
In-Reply-To: <203039@nixpkgs.nixlore.dev>
References: <203039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203039#issuecomment-1328034547
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since we are using GOPROXY=file:// to inject dependencies, we should not need to use -mod=vendor.

Don't understand what you mean?

https://github.com/NixOS/nixpkgs/blob/eaf80fc85ec93b20594dfc186df6a63dff07abc9/pkgs/build-support/go/module.nix#L168

https://github.com/NixOS/nixpkgs/blob/eaf80fc85ec93b20594dfc186df6a63dff07abc9/pkgs/build-support/go/module.nix#L180-L181

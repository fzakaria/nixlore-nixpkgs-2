From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Tue, 07 Feb 2023 15:39:47 +0000
Message-ID: <168092.c1420983216@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1420983216
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @WolfangAukang can you share instructions on how we can use it from your personal repo? Thanks!

Add my repo to your flake inputs (remember it must be in the `git+https` format and reference the `main` branch). From there, you can reference it from the nixosModules. For example, if you set it as `wolfangaukang` on your inputs, then on the modules list of the server you want to build, add `wolfangaukang.nixosModules.cloudflare-warp`.

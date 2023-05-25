From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Thu, 25 May 2023 16:24:01 +0000
Message-ID: <160802.c1563185273@nixpkgs.nixlore.dev>
In-Reply-To: <160802@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#issuecomment-1563185273
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Time to get back to the PR again since it should be useful for things like foreign Docker builds. musl is still a problem but I think we can keep the dynamically-linked QEMU as the default for `emulatedSystems`.

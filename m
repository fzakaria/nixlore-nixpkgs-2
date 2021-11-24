From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: Update alicloud to v1.144.0
Date: Wed, 24 Nov 2021 06:40:42 +0000
Message-ID: <147225.c977577082@nixpkgs.nixlore.dev>
In-Reply-To: <147225@nixpkgs.nixlore.dev>
References: <147225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147225#issuecomment-977577082
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could apply patches to update the go mod file? https://github.com/NixOS/nixpkgs/blob/cee6c6ca4e65fa0c5931968bd03e404ba3436072/pkgs/development/go-modules/generic/default.nix#L73
I don't know if `proxyVendor` is affected by this: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#go-modules-ssec-language-go

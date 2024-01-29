From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to use the nix node SDK for pulumi ?
Date: Mon, 29 Jan 2024 13:51:18 +0000
Message-ID: <218815.c1914737459@nixpkgs.nixlore.dev>
In-Reply-To: <218815@nixpkgs.nixlore.dev>
References: <218815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218815#issuecomment-1914737459
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now I would use buildNpmPackage from nixpkgs that is much better.
So you need:
- pulumi
- the provider
- and the client 

I would like to have a clear documentation on how to have a working setup without needing to phone home  https://github.com/pulumi/pulumi/issues/14525

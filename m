From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nassl: improve overridden openssl versions
Date: Sun, 07 Nov 2021 17:42:25 +0000
Message-ID: <144939.c962652041@nixpkgs.nixlore.dev>
In-Reply-To: <144939@nixpkgs.nixlore.dev>
References: <144939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144939#issuecomment-962652041
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately marking it with `knownVulnerabilities` stops ofborg from building it and that's my only way of testing it on aarch64.

You can use this trick to build to other architectures: https://nixos.wiki/wiki/NixOS_on_ARM#Compiling_through_QEMU

It is slow, but in this case I don't think it will take that much time.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: make udev rules dependency linux-only
Date: Tue, 27 Oct 2020 15:03:34 +0000
Message-ID: <101847.c717306787@nixpkgs.nixlore.dev>
In-Reply-To: <101847@nixpkgs.nixlore.dev>
References: <101847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101847#issuecomment-717306787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 I think this package has no C/C++ sources, it's probably coming from a dependency - perhaps python3Packages.protobuf? 

That sounds reasonable. I don't think it is a good idea to disable that flag for every package. We should probably disable it if clang is used on darwin.

> That said I haven't actually tested this on darwin and will be grateful for any feedback.

I can't fully test it cause I don't own the hardware.

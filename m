From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: make udev rules dependency linux-only
Date: Tue, 27 Oct 2020 14:14:26 +0000
Message-ID: <101847.c717273321@nixpkgs.nixlore.dev>
In-Reply-To: <101847@nixpkgs.nixlore.dev>
References: <101847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101847#issuecomment-717273321
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I think this package has no C/C++ sources, it's probably coming from a dependency - perhaps python3Packages.protobuf? That said I haven't actually tested this on darwin and will be grateful for any feedback.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: optionally disable overriding fileSystems
Date: Mon, 24 Jul 2023 23:40:37 +0000
Message-ID: <238847.c1648764312@nixpkgs.nixlore.dev>
In-Reply-To: <238847@nixpkgs.nixlore.dev>
References: <238847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238847#issuecomment-1648764312
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I am quite torn about this PR though I think @nikstur has a point on the goals it tries to achieve: enabling someone to override completely the filesystems.

We discussed a lot and we concluded this is also the manifestation of the fact that the QEMU test module has grown a lot and we probably need to do a split up in lower level design and higher level design while keeping compatibility with the historical knobs and offering a new lower level module for different usecases.

In the time being, this PR presents the advantage of fixing the pains and sharp edges for @nikstur. I'm inclined to merge it for the time being and start working on the newer split-up design ASAP.

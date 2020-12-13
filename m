From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: 19.1.0 -> 20.0.0
Date: Sun, 13 Dec 2020 10:09:21 +0000
Message-ID: <105454.c743982806@nixpkgs.nixlore.dev>
In-Reply-To: <105454@nixpkgs.nixlore.dev>
References: <105454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105454#issuecomment-743982806
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why it uses the 32 bit version at all? I don't see any 32-bit usage in the nix code.

`build-fhs-userenv` includes 32-bit versions by default when `multiPkgs` is passed in.

> On x86_64 they are added to targetPkgs and in addition their 32bit
> versions are also installed.

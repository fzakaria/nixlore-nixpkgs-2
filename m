From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "lvm2-activation-generator: lvmconfig failed" displayed during boot etc.
Date: Thu, 12 Nov 2020 12:27:31 +0000
Message-ID: <103188.c726047495@nixpkgs.nixlore.dev>
In-Reply-To: <103188@nixpkgs.nixlore.dev>
References: <103188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103188#issuecomment-726047495
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Detecting if lvm is used sadly isn't trivial. For filesystems (in `fileSystems.`) we can just look at the `fsType` and enable the respective kernel modules and tools, but how would that be done for lvm?

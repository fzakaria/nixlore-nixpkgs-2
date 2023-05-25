From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.mountHostNixStore` option
Date: Thu, 25 May 2023 16:31:58 +0000
Message-ID: <227881.c1563194644@nixpkgs.nixlore.dev>
In-Reply-To: <227881@nixpkgs.nixlore.dev>
References: <227881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227881#issuecomment-1563194644
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this what the installer tests are for? Testing LUKS doesn't necessarily mean testing the store being on the root fs, and the latter is significantly less lightweight as a test.

Now you are saying this, I feel relieved, **I** don't have to implement a NixOS test trick for that actually indeed. I can just try to unlock LUKS on another disk, do you agree with this?

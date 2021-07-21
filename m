From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPI4 / usb-storage & xhci_hcd & swiotlb buffer problem filling systemd journal with SSD on USB
Date: Wed, 21 Jul 2021 12:51:40 +0000
Message-ID: <130499.c884164667@nixpkgs.nixlore.dev>
In-Reply-To: <130499@nixpkgs.nixlore.dev>
References: <130499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130499#issuecomment-884164667
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Hard to say. I found some information that link this problem to some update on kernel on 5.10 version : 
- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=939697
- https://lore.kernel.org/linux-usb/fde7e11f-5dfc-8348-c134-a21cb1116285@redhat.com/T/#med0c62ef15f6be58fa86b5abfc078a8e580b8185

Is there a way to test nixos 25.x with : 
- a new kernel 5.X, perhaps fixed ?
- an old release stable 4.x kernel without the regression ?

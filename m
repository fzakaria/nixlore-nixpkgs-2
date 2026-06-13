From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen resize not working in QEMU/KVM Plasma guest
Date: Sat, 13 Jun 2026 17:50:39 +0000
Message-ID: <239490.c4699312293@nixpkgs.nixlore.dev>
In-Reply-To: <239490@nixpkgs.nixlore.dev>
References: <239490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239490#issuecomment-4699312293
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i guess users should switch to virtio since qxl has been [deprecated](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/8/html/8.4_release_notes/deprecated_functionality#deprecated-functionality_virtualization)...

Virtio is really a downgrade compared to QXL in term of performance and stability. I tested it and resize kind of works, but it glitches a lot and sometimes the screen even remains black, forcing me to kill the VM.

Man, red hat really dropped the ball here. They abandoned SPICE and now recommend proprietary software instead, it's quite ridiculous.

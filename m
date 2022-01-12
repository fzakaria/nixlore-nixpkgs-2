From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virsh/qemu: The -accel and "-machine accel=" options are incompatible
Date: Wed, 12 Jan 2022 23:49:52 +0000
Message-ID: <154710.c1011555790@nixpkgs.nixlore.dev>
In-Reply-To: <154710@nixpkgs.nixlore.dev>
References: <154710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154710#issuecomment-1011555790
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading that right, a qemu-kvm script is no longer required, and can just be a symlink to the appropriate QEMU binary for the architecture.  That's what Fedora's doing now, at least (verified in a container).  Perhaps we should be looking at a similar change.

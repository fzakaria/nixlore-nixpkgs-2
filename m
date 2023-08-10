From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add "systemd" udev TAG to `/dev/{kvm,sev}`
Date: Thu, 10 Aug 2023 11:03:07 +0000
Message-ID: <247107.c1673010816@nixpkgs.nixlore.dev>
In-Reply-To: <247107@nixpkgs.nixlore.dev>
References: <247107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247107#issuecomment-1673010816
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expanding the quote from above:

> systemd will dynamically create device units for all kernel devices that are marked with the "systemd" udev tag (by default all block and network devices, and a few others)

I propose opening an issue upstream, I don't see a reason to why`dev-kvm.device` couldn't be part of these "few others". Configuring this only downstream in NixOS won't fix it in other places.

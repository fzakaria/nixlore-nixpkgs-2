From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd failed to start on nixos-unstable-small
Date: Sun, 17 Jan 2021 23:51:29 +0000
Message-ID: <109537.c761902835@nixpkgs.nixlore.dev>
In-Reply-To: <109537@nixpkgs.nixlore.dev>
References: <109537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109537#issuecomment-761902835
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ninlives is it solved? I'm on nixos-unstable and it's broken. The libvirtd daemon is running, but the socket path it creates is `/run/libvirt/libvirt-sock`, not `/var/lib/run/libvirt/libvirt-sock` that virsh and virt-manager try to use.

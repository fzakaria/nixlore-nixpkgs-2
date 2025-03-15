From: "iamwo0" <iamwo0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd.service is restarted when activating the system config?
Date: Sat, 15 Mar 2025 14:44:32 +0000
Message-ID: <92764.c2726681643@nixpkgs.nixlore.dev>
In-Reply-To: <92764@nixpkgs.nixlore.dev>
References: <92764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92764#issuecomment-2726681643
X-GitHub-Login: iamwo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm useing ubuntu 24.04 desktop, and I'm trying to start libvirtd, but it auto turn inactive after 2 minutes. I'v run`journalctl -u libvirtd.service -b` and got logs like this:
```bash
Mar 15 22:34:20 right systemd[1]: libvirtd.service: Found left-over process 2362 (dnsmasq) in control group while starting unit. Ignoring.
Mar 15 22:34:20 right systemd[1]: libvirtd.service: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Mar 15 22:34:20 right systemd[1]: Starting libvirtd.service - libvirt legacy monolithic daemon...
Mar 15 22:34:21 right systemd[1]: Started libvirtd.service - libvirt legacy monolithic daemon.
Mar 15 22:34:21 right dnsmasq[2362]: read /etc/hosts - 101 names
Mar 15 22:34:21 right dnsmasq[2362]: read /var/lib/libvirt/dnsmasq/default.addnhosts - 2 names
Mar 15 22:36:21 right systemd[1]: libvirtd.service: Deactivated successfully.
Mar 15 22:36:21 right systemd[1]: libvirtd.service: Unit process 2362 (dnsmasq) remains running after unit stopped.
```

I don't know what can I do now, please help me. TKS!

From: "kellian-cottart" <kellian-cottart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Fri, 22 Apr 2022 10:55:23 +0000
Message-ID: <166858.c1106384029@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1106384029
X-GitHub-Login: kellian-cottart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@astralbijection I can see that you tried to implement what [stevenewey](https://github.com/stevenewey/lxd-vms-on-nixos) did in his `lxd-vms-on-nixos` repo. I will try to fork your repo and see if I can come up with a different solution, because I need `virtfs-proxy-helper`.
I don't think you implemented his [virtiofsd.nix](https://github.com/stevenewey/lxd-vms-on-nixos/blob/master/etc/nixos/virtiofsd.nix) file. Have you encountered limitations or is it simply that you didn't need this functionality ?
Best regards.

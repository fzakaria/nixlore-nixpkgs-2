From: "TechnoStrife" <TechnoStrife@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartctl_exporter ignores nvme devices by default
Date: Thu, 21 Aug 2025 08:13:22 +0000
Message-ID: <210041.c3209492281@nixpkgs.nixlore.dev>
In-Reply-To: <210041@nixpkgs.nixlore.dev>
References: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041#issuecomment-3209492281
X-GitHub-Login: TechnoStrife
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone still finds this issue, make sure to reboot the machine so that new udev ACL rules (introduced by #333961) can be applied to the drives.

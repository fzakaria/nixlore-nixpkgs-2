From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] linux: remove 5.18
Date: Wed, 23 Nov 2022 22:06:42 +0000
Message-ID: <191774.c1325712435@nixpkgs.nixlore.dev>
In-Reply-To: <191774@nixpkgs.nixlore.dev>
References: <191774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191774#issuecomment-1325712435
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, I would also really prefer to use kernel 5.19 because it is the latest kernel that has zfs support, which I need, and it has the amd-pstate module, which is much better for my laptop because kernel 5.15 uses acpi-cpufreq and it makes the laptop run a lot more hot. I had originally used `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;` so that's how I ended up using 5.19, and I wasn't aware of its end of life until I updated my flake just now. so I hope I can also request for that here. :pray:

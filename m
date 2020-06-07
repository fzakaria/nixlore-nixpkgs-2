From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Support Raspberry Pi 4 (8 GB)
Date: Sun, 07 Jun 2020 08:41:00 +0000
Message-ID: <89717.c640178325@nixpkgs.nixlore.dev>
In-Reply-To: <89717@nixpkgs.nixlore.dev>
References: <89717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89717#issuecomment-640178325
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

raspberrypi-tools in your patchset tries to apply the `tools-dont-install-sysv-init-scripts.patch` which doesn't apply anymore - `interface/vmcs_host/linux/vcfiled/CMakeLists.txt` doesn't exist anymore, and it looks like it won't be needed.

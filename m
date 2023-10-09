From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8152-udev-rules: init at 2.16.3.20221209
Date: Mon, 09 Oct 2023 16:39:58 +0000
Message-ID: <240973.c1753333938@nixpkgs.nixlore.dev>
In-Reply-To: <240973@nixpkgs.nixlore.dev>
References: <240973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240973#issuecomment-1753333938
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your adapter uses this driver, you can try adding this package to `services.udev.packages`. You'll also need to add the needed kernel modules to `boot.initrd.availableKernelModules`.

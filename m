From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2020-12-07 -> unstable-2021-10-18
Date: Thu, 18 Nov 2021 23:56:29 +0000
Message-ID: <145395.c973482316@nixpkgs.nixlore.dev>
In-Reply-To: <145395@nixpkgs.nixlore.dev>
References: <145395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145395#issuecomment-973482316
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, this is a really difficult package to test since it doesn't seem to work in the traditional QEMU VM

Try adding `"bochs_drm"` to `boot.initrd.kernelModules`. Not sure it will work, but that's IIRC the driver it uses for modesetting, and likely why plymouth doesn't seem to work.

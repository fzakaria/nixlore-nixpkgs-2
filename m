From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Mon, 11 Aug 2025 22:19:51 +0000
Message-ID: <154163.c3177064656@nixpkgs.nixlore.dev>
In-Reply-To: <154163@nixpkgs.nixlore.dev>
References: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-3177064656
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps to save others some time, the `ERROR: modpost: "__aeabi_uldivmod"` errors persist even with `hardware.enableAllHardware = lib.mkForce false;`. I experience these when trying to cross compile from `x86_64-linux` to `armv7l-linux`.

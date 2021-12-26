From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with RDRAND on AMD Ryzen
Date: Sun, 26 Dec 2021 22:29:40 +0000
Message-ID: <152270.c1001249671@nixpkgs.nixlore.dev>
In-Reply-To: <152270@nixpkgs.nixlore.dev>
References: <152270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152270#issuecomment-1001249671
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rdrand shipped broken on some AMD processors, is your firmware up to date?

Might also be able to fix with `hardware.cpu.amd.updateMicrocode = true;`in your config on the old version before upgrading.

There may also be a more recent issue and I'm not sure if it's patched: Looking at https://github.com/systemd/systemd/issues/18184#issuecomment-758155962

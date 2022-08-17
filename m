From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't enable packagekit by default
Date: Wed, 17 Aug 2022 15:41:20 +0000
Message-ID: <187132.c1218186661@nixpkgs.nixlore.dev>
In-Reply-To: <187132@nixpkgs.nixlore.dev>
References: <187132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187132#issuecomment-1218186661
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/NixOS/nixpkgs/pull/70931 and https://github.com/OpenPrinting/system-config-printer/blob/e4769ac3fcbce2bd76bf560e11d1230e909ec12d/install-printerdriver.py#L137, I think, at worst, it will fail at runtime. Probably does even with PackageKit service installed – at the time system-config-printer PR was merged, the PackageKit definitely did not work.

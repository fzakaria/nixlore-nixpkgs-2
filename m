From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: add "sdhci_pci" to availableKernelModules
Date: Fri, 22 Jan 2021 04:13:13 +0000
Message-ID: <110435.c765108621@nixpkgs.nixlore.dev>
In-Reply-To: <110435@nixpkgs.nixlore.dev>
References: <110435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110435#issuecomment-765108621
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a trivial change which can help people get going with NixOS, it should be backported to the current stable too.

For anyone confused, this simply adds a module (and its dependencies) to the initrd.

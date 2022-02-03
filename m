From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Thu, 03 Feb 2022 03:35:18 +0000
Message-ID: <139075.c1028571269@nixpkgs.nixlore.dev>
In-Reply-To: <139075@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#issuecomment-1028571269
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The validation portion must catch all warnings and errors because the config checker does not distinguish between invalid syntax and invalid data. Admittedly this is not as flexible as type checking in the module system but it is a necessity given the limitations of freeform modules.

In this case, it seems the `ca-references` experimental feature have been removed as per https://github.com/NixOS/nix/issues/5913#issuecomment-1013513176.

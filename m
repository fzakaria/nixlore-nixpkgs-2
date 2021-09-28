From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Timeshift request
Date: Tue, 28 Sep 2021 10:28:21 +0000
Message-ID: <139659.c929061911@nixpkgs.nixlore.dev>
In-Reply-To: <139659@nixpkgs.nixlore.dev>
References: <139659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139659#issuecomment-929061911
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see the benefits for NixOS. Why snapshot your system when you can rebuild it any time (or roll back to it), which is less fragile than using a non NixOS-aware tool for the snapshotting.
A more reasonable use case would be to use this from nixpkgs on a non-NixOS distro.
You can try running `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 139738"` to evaluate the CLI. The GUI version needs some more patching of hardcoded paths (config in /etc,...).

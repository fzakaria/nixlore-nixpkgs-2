From: "whazor" <whazor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fusion 360 through wine
Date: Sun, 23 Mar 2025 14:45:45 +0000
Message-ID: <171182.c2746253336@nixpkgs.nixlore.dev>
In-Reply-To: <171182@nixpkgs.nixlore.dev>
References: <171182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171182#issuecomment-2746253336
X-GitHub-Login: whazor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Autiodesk-Fusion-360-for-Linux scripts say they added NixOS support, but they are using `nix-env` ([source](https://github.com/cryinkfly/Autodesk-Fusion-360-for-Linux/blob/dcabf2514314ef704612a93692047a6697de0d1f/files/setup/autodesk_fusion_installer_x86-64.sh#L218-L225)) which is not ideal. It looks like if you have the commands installed, then it skips the installation.

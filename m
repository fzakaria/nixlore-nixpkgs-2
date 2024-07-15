From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Mon, 15 Jul 2024 02:52:32 +0000
Message-ID: <260754.c2227622469@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2227622469
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear: The intention going forward is for board-specific support to be done in https://github.com/NixOS/nixos-hardware. Realistically, this should be an issue on that repo, not nixpkgs. Ideally, the rpi kernels would be moved out of nixpkgs altogether.

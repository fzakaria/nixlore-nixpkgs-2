From: "CheariX" <CheariX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatic screen resize no longer works after upgrading to nixos 22.05
Date: Fri, 17 Jun 2022 07:37:57 +0000
Message-ID: <176644.c1158586506@nixpkgs.nixlore.dev>
In-Reply-To: <176644@nixpkgs.nixlore.dev>
References: <176644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176644#issuecomment-1158586506
X-GitHub-Login: CheariX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same bug.
It happens with both, `stable.open-vm-tools` (12.0.0) and `unstable.open-vm-tools` (12.0.5).

If i add `vmware` to `services.xserver.videoDrivers`, everything works again as expected.
Maybe https://github.com/NixOS/nixpkgs/commit/ecc36827c655dff22e60948545081e875d473c93 causes this bug?

@dasJ, can you help?

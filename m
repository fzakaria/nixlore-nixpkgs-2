From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Tue, 25 Apr 2023 00:39:52 +0000
Message-ID: <121903.c1521005680@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-1521005680
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie - my impression is that qemu from nixpkgs now has working HVF support on aarch64-darwin due to the `sigtool` fixes that @thefloweringash and I collaborated on.

Beyond that I am unaware of anyone pursuing the fancier networking entitlements that @lloeki requested.

If this accurately describes the overall state of things then my only further suggestion is that, documentation-wise, either this issue should be marked fixed and a new one opened for those remaining improvements or that this issue be left open (and possibly retitled) to better reflect the remaining work that could reasonably be done here.

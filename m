From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Tue, 11 Jul 2023 13:46:04 +0000
Message-ID: <179713.c1630865752@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1630865752
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What? That's really confusing. It worked for me. I tried to change it to what you posted in your last comment  and then it gives me the following when doing `nix-build -A openocd-rp2040`
```
error: hash mismatch in fixed-output derivation '/nix/store/2p9za4c0lhv6iv0vswv5rcp2wp4vqd78-openocd-8e3c38f.drv':
         specified: sha256-4pY4Kzad53mmnnJDLl2FBDuulUldIo1NcNYzZKSCZts=
            got:    sha256-xNYDDFtplfw1rJmUeHFDxSoUC5F+xUUJWrgv2mIZhkk=
error: 1 dependencies of derivation '/nix/store/qhscpvd4i7n12schahvzxds1zz6n187q-openocd-rp2040-0.11.0.drv' failed to build
```

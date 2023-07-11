From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Tue, 11 Jul 2023 10:00:11 +0000
Message-ID: <179713.c1630531866@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1630531866
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the hash upstream changed: 
```
error: hash mismatch in fixed-output derivation '/nix/store/32v4iqlhj5imfq6j2hwhx05mqjaanyy3-openocd-8e3c38f.drv':
         specified: sha256-xNYDDFtplfw1rJmUeHFDxSoUC5F+xUUJWrgv2mIZhkk=
            got:    sha256-4pY4Kzad53mmnnJDLl2FBDuulUldIo1NcNYzZKSCZts=
error: 1 dependencies of derivation '/nix/store/v295cpshj8n4csxr1q8pd22hrdi66myi-openocd-rp2040-0.11.0.drv' failed to build
```

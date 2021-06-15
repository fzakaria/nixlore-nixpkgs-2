From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Tue, 15 Jun 2021 11:52:31 +0000
Message-ID: <121903.c861433691@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-861433691
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work with hypervisor acceleration on Darwin/x86. I cannot test Darwin/ARM, but since code signing is handled more strictly there, I can imagine that this breaks HVF.

If that is the case, I would agree to reopen this issue until code signing with entitlements is available in Nixpkgs.

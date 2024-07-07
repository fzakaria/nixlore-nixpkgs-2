From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel Lockdown is not enabled
Date: Sun, 07 Jul 2024 06:38:32 +0000
Message-ID: <251159.c2212342624@nixpkgs.nixlore.dev>
In-Reply-To: <251159@nixpkgs.nixlore.dev>
References: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159#issuecomment-2212342624
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Lyndeno Simply compiling in the lockdown LSM (which is what this dummy patch does) won't break hibernation--you'd also need to explicitly enable lockdown on the kernel command line. If the lockdown LSM is ever added to the NixOS kernel, you wouldn't have to worry about it breaking hibernation.

Good to know, thanks. Reading the kernel mailing list about lockdown support gave me the impression that lockdown was enabled unconditionally when booting with secure boot.

But as long as it has to be explicitly enabled, or there is an option to manually disable it, then that is fine.

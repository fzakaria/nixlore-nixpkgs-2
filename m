From: "Liassica" <Liassica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel Lockdown is not enabled
Date: Sat, 06 Jul 2024 19:19:28 +0000
Message-ID: <251159.c2211891036@nixpkgs.nixlore.dev>
In-Reply-To: <251159@nixpkgs.nixlore.dev>
References: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159#issuecomment-2211891036
X-GitHub-Login: Liassica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lyndeno Simply compiling in the lockdown LSM (which is what this dummy patch does) won't break hibernation--you'd also need to explicitly enable lockdown on the kernel command line. If the lockdown LSM is ever added to the NixOS kernel, you wouldn't have to worry about it breaking hibernation.

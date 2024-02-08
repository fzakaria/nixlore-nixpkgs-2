From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel Lockdown is not enabled
Date: Thu, 08 Feb 2024 17:48:48 +0000
Message-ID: <251159.c1934642846@nixpkgs.nixlore.dev>
In-Reply-To: <251159@nixpkgs.nixlore.dev>
References: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159#issuecomment-1934642846
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's bad to have it disabled by default, but I don't see the harm in having an option to enable it without having to recompile the kernel locally. The question of whether it's possible to have a kernel with lockdown on nixos isn't really a question, you can already do it with the above patch. The only question is whether doing so forces you to locally recompile the kernel. I understand the issue it has with reproducibility.

> At the very least, it would be nice to have a build in nixpkgs that has this patch enabled (i.e. add an enableLockdown setting for all kernel builds) so it doesn't take 40 minutes for me to update every time there's a new version released.

Yeah, but the cost of doing that is very expensive, we have to mind the resources taken to rebuild kernel every time there are new kernels for every kernel and the storage cost involved.

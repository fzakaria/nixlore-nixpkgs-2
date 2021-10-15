From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Fri, 15 Oct 2021 05:51:42 +0000
Message-ID: <141596.c944021624@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-944021624
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> @PhDyellow Maybe it's more explicit if you'd change the title to something which makes it clear that this issue apparently happens for all virtualized VM hosts.

Sure, I didn't want to generalise from my own bug, but clearly others are experiencing issues in different places too. For `singularity-tools`, I'm pretty sure the issue comes through the `runInLinuxVM` line.

#83920 and #95956 might be related, where people were working on the cpu options.

I'm not sure how to handle the problem in nixpkgs proper, but I think I can come up with an overlay for `qemu-common` as a temporary fix.

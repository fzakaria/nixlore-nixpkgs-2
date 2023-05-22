From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-252 loading initrd renders some systems unbootable with "Error preparing initrd: Bad Buffer Size" (suspected broken EFI implementation)
Date: Mon, 22 May 2023 13:15:29 +0000
Message-ID: <227431.c1557204234@nixpkgs.nixlore.dev>
In-Reply-To: <227431@nixpkgs.nixlore.dev>
References: <227431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227431#issuecomment-1557204234
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we wait for a stable backport from upstream, or include the patch in nixpkgs for the time being?

In all the cases, a systemd rebuild will have to go through staging, so I'd say: we can afford one or two days and do the patch thing for the next staging-23.05.

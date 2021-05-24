From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Mon, 24 May 2021 06:21:07 +0000
Message-ID: <124215.c846782393@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-846782393
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm affected by this issue as well. Currently cannot deploy to any of my systems due to it. 

I attempted  `documentation.info.enable = false`, but it had no effect on the issue for me on my AArch64 systems. It does, however, work around the problem on my x86 systems.

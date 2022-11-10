From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_4_9: remove
Date: Thu, 10 Nov 2022 11:57:05 +0000
Message-ID: <200218.c1310175741@nixpkgs.nixlore.dev>
In-Reply-To: <200218@nixpkgs.nixlore.dev>
References: <200218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200218#issuecomment-1310175741
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's going to be EOL soon and we won't have it in the stable release, I don't see why we should carry it in unstable.

These older kernels are around in case someone needs them for some fringe use-case and because their maintenance burden for us is basically 0. We don't *need* to keep them.  

We could drop everything except the latest release and maybe the latest LTS kernel and it'd be a perfectly acceptable thing to do for a distro. Fedora and Arch do that respectively. It's just more likely that we break someone's fringe use-case by removing more recent kernels which is why I don't like that idea but we totally could.

I like the simplicity of keeping the same set of kernels in all maintained releases.

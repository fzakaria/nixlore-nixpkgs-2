From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15.118 NPE / memory fault in amdgpu (breaks system)
Date: Tue, 27 Jun 2023 16:33:41 +0000
Message-ID: <240017.c1609867647@nixpkgs.nixlore.dev>
In-Reply-To: <240017@nixpkgs.nixlore.dev>
References: <240017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240017#issuecomment-1609867647
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the upstream issue:
> 
> > This landed in other stable trees too.  Can you also cross reference this against 6.3.8 or 6.1.34?  If one (or both) of those work properly we're at least missing backports.
> 
> Sounds like some of the people in this thread would be in a good position to post an answer to this question on the upstream issue, which would help in getting it solved. ...
> 
> (Also, if it's found that 6.3 or 6.1 work, then we can give people a workaround until a fix makes it into channels.)

Just yeeted `boot.kernelPackages = pkgs.linuxPackages_6_3;` (6.3.9 i think) and it works fine.

So i guess its a backports issue?

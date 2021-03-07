From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 07 Mar 2021 09:55:21 +0000
Message-ID: <102341.c792248853@nixpkgs.nixlore.dev>
In-Reply-To: <102341@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#issuecomment-792248853
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Could we merge this so anbox is functional, while waiting for a PR that uses module patches?
> > 
> > 
> > Yes. please leave out the kernel changes for now.
> 
> Do you mean to merge this without any kernel changes at all? Or to just build in the drivers with =y, and worry about making them build as modules later. I think you mean the latter since anbox won't work at all without the drivers?

Would it be reasonable to require the zen kernel that for anbox user's and hope that eventually we get module support for android related drivers?

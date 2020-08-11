From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does system.nssModules force nscd?
Date: Tue, 11 Aug 2020 07:44:23 +0000
Message-ID: <95107.c671785955@nixpkgs.nixlore.dev>
In-Reply-To: <95107@nixpkgs.nixlore.dev>
References: <95107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95107#issuecomment-671785955
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why don't you really want nscd?
> 
> It will double-cache my DNS requests that are already cached by systemd-resolved

I thought by default nixpkgs's `nscd` **doesn't** cache anything anymore these days?
(https://github.com/NixOS/nixpkgs/blob/29062cec8d214013a8e1f944d16e32c36294e0d0/nixos/modules/services/system/nscd.conf) for reference

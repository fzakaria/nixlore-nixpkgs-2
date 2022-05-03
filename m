From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbimager: init at 1.0.8
Date: Tue, 03 May 2022 13:16:57 +0000
Message-ID: <147197.c1116086241@nixpkgs.nixlore.dev>
In-Reply-To: <147197@nixpkgs.nixlore.dev>
References: <147197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147197#issuecomment-1116086241
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for creating the package! I was looking for that as an Etcher alternative.
> 
> Would it make sense to also add an "usbimager-x11" variant like in AUR?
> 

It has been a while since I did this, but if I remember/understand correctly then compiling without libui will be equivalent to the "usbimager-x11" variant in AUR due to this line:
```
 ++ lib.optional (!withLibui) libX11
```

> Have you actually tried building and running on darwin and windows? If it would be broken there it does not make a lot of sense to have it enabled.
> 

No, I don't have darwin/windows machines. Not sure what to do in this case as it is neither broken nor working just untested on darwin/windows.

> Can you check the comments from Sandro? Would be great to get this merged.

You jumped in and answered my questions (thanks!), so yes. I'll address them soon :)
